begin;

-- Serialize the backfill with new signups so existing accounts get the first tags.
lock table auth.users in share row exclusive mode;

create table public.account_profiles (
  user_id uuid primary key references auth.users (id) on delete cascade,
  tag text not null unique
);

create table public.account_tag_counter (
  singleton boolean primary key check (singleton),
  last_number bigint not null check (last_number >= 0)
);

alter table public.account_profiles enable row level security;
alter table public.account_tag_counter enable row level security;
revoke all on public.account_profiles, public.account_tag_counter
  from public, anon, authenticated;
grant select on public.account_profiles to authenticated;

create policy "Account owner reads profile" on public.account_profiles
  for select to authenticated using ((select auth.uid()) = user_id);

insert into public.account_profiles (user_id, tag)
select id, 'deokive' || row_number() over (order by created_at, id)
from auth.users;

insert into public.account_tag_counter (singleton, last_number)
select true, count(*) from public.account_profiles;

create function public.assign_account_tag()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  next_number bigint;
begin
  update public.account_tag_counter
     set last_number = last_number + 1
   where singleton
   returning last_number into strict next_number;
  insert into public.account_profiles (user_id, tag)
  values (new.id, 'deokive' || next_number);
  return new;
end;
$$;

revoke all on function public.assign_account_tag()
  from public, anon, authenticated;

create trigger assign_deokive_account_tag
  after insert on auth.users
  for each row execute function public.assign_account_tag();

create function public.update_account_tag(p_tag text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  account_id uuid := auth.uid();
  normalized_tag text := lower(regexp_replace(btrim(p_tag), '^@', ''));
begin
  if account_id is null then
    raise insufficient_privilege using message = 'Authentication required';
  end if;
  if normalized_tag is null or normalized_tag !~ '^[a-z0-9_]{2,20}$'
     or normalized_tag = 'admin' or normalized_tag ~ '^deokive[0-9]+$' then
    raise invalid_parameter_value using message = 'Invalid or reserved tag';
  end if;

  update public.account_profiles
     set tag = normalized_tag
   where user_id = account_id;
  if not found then
    raise sqlstate 'PT404' using message = 'Account profile not found';
  end if;
  return normalized_tag;
exception
  when unique_violation then
    raise sqlstate 'PT409' using message = 'Tag already in use';
end;
$$;

revoke all on function public.update_account_tag(text)
  from public, anon, authenticated;
grant execute on function public.update_account_tag(text) to authenticated;

commit;
