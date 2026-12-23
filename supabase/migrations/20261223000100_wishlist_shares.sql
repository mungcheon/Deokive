-- Only the two RPCs below are public. No direct table access or list endpoint.
begin;
create schema if not exists wishlist_private;
revoke all on schema wishlist_private from public, anon, authenticated;
create table if not exists wishlist_private.snapshots (
  owner_hash bytea primary key,
  view_id uuid unique not null default gen_random_uuid(),
  expires_at timestamptz not null,
  entries jsonb not null,
  payload_size integer not null
);
alter table wishlist_private.snapshots enable row level security;
revoke all on wishlist_private.snapshots from public, anon, authenticated;
create index if not exists wishlist_expiry on wishlist_private.snapshots(expires_at);

create or replace function public.manage_wishlist(
  p_owner uuid, p_action text, p_hours integer default null, p_entries jsonb default null
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  owner_key bytea := sha256(convert_to(p_owner::text, 'UTF8'));
  entry jsonb;
  bytes integer;
begin
  if owner_key is null then raise exception 'missing key'; end if;
  if p_action = 'stop' then
    delete from wishlist_private.snapshots where owner_hash = owner_key;
    return null;
  elsif p_action = 'publish' then
    bytes := octet_length(p_entries::text);
    if p_hours is null or p_hours not in (1,6,24) or bytes is null or bytes > 2097152
       or jsonb_typeof(p_entries) <> 'array' or jsonb_array_length(p_entries) not between 1 and 500
    then raise exception 'invalid wishlist'; end if;
    for entry in select value from jsonb_array_elements(p_entries) loop
      if jsonb_typeof(entry) <> 'object'
        or entry - array['name','asset','photo']::text[] <> '{}'::jsonb
        or jsonb_typeof(entry->'name') is distinct from 'string'
        or length(btrim(entry->>'name')) not between 1 and 500
        or (entry ? 'asset' and (jsonb_typeof(entry->'asset') is distinct from 'string'
            or entry->>'asset' !~ '^assets/catalog_images/[a-f0-9]{20}[.]webp$'))
        or (entry ? 'photo' and (entry ? 'asset' or jsonb_typeof(entry->'photo') is distinct from 'string'
            or length(entry->>'photo') > 131072 or entry->>'photo' !~ '^/9j/[A-Za-z0-9+/]*={0,2}$'))
      then raise exception 'invalid wishlist item'; end if;
    end loop;
    -- Serialize the storage budget check. Renewing replaces the old link.
    perform pg_advisory_xact_lock(812927423);
    delete from wishlist_private.snapshots where expires_at <= clock_timestamp();
    if (select coalesce(sum(payload_size),0) from wishlist_private.snapshots
        where owner_hash <> owner_key) + bytes > 134217728
       or (select count(*) from wishlist_private.snapshots where owner_hash <> owner_key) >= 5000
    then raise exception 'sharing capacity reached'; end if;
    insert into wishlist_private.snapshots(owner_hash, expires_at, entries, payload_size)
    values (owner_key,clock_timestamp()+make_interval(hours=>p_hours),p_entries,bytes)
    on conflict (owner_hash) do update set view_id=gen_random_uuid(),
      expires_at=excluded.expires_at,entries=excluded.entries,payload_size=excluded.payload_size;
  elsif p_action is distinct from 'status' then
    raise exception 'invalid action';
  end if;
  return (select jsonb_build_object('id',view_id,'expires',expires_at,'now',clock_timestamp())
    from wishlist_private.snapshots where owner_hash=owner_key and expires_at>clock_timestamp());
end $$;

create or replace function public.read_wishlist(p_id uuid, p_status boolean default false)
returns jsonb language sql security definer set search_path = '' as $$
  select jsonb_build_object('id',view_id,'expires',expires_at,'now',clock_timestamp(),
          'entries',case when not p_status then entries end)
  from wishlist_private.snapshots where view_id=p_id and expires_at>clock_timestamp()
$$;
revoke all on function public.manage_wishlist(uuid,text,integer,jsonb), public.read_wishlist(uuid,boolean) from public;
grant execute on function public.manage_wishlist(uuid,text,integer,jsonb), public.read_wishlist(uuid,boolean) to anon, authenticated;
create extension if not exists pg_cron;
select cron.schedule('deokive-expired-wishlists','* * * * *',
  'delete from wishlist_private.snapshots where expires_at <= clock_timestamp()');
commit;
