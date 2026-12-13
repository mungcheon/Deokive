begin;

create table public.account_archives (
  user_id uuid primary key references auth.users (id) on delete cascade,
  revision bigint not null default 1 check (revision > 0),
  archive jsonb not null check (
    jsonb_typeof(archive) = 'object'
    and octet_length(archive::text) <= 262144
  ),
  updated_at timestamptz not null default now()
);

alter table public.account_archives enable row level security;

revoke all on table public.account_archives from public, anon, authenticated;
grant select on table public.account_archives to authenticated;

create policy "Account owners can read their archive"
  on public.account_archives for select to authenticated
  using ((select auth.uid()) = user_id);

-- Expected revision 0 creates the first snapshot. A device with a stale
-- revision must fetch the current snapshot before it can resolve the conflict.
create function public.save_account_archive(
  p_archive jsonb,
  p_expected_revision bigint
)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  account_id uuid := auth.uid();
  saved_revision bigint;
begin
  if account_id is null then
    raise insufficient_privilege using message = 'Authentication required';
  end if;

  if p_expected_revision is null or p_expected_revision < 0
     or jsonb_typeof(p_archive) is distinct from 'object' then
    raise invalid_parameter_value using message = 'Invalid account archive';
  end if;

  if octet_length(p_archive::text) > 262144 then
    raise sqlstate 'PT413' using message = 'Account archive quota exceeded';
  end if;

  if p_expected_revision = 0 then
    insert into public.account_archives (user_id, archive)
      values (account_id, p_archive)
      on conflict (user_id) do nothing
      returning revision into saved_revision;
  else
    update public.account_archives
      set archive = p_archive, revision = revision + 1, updated_at = now()
      where user_id = account_id and revision = p_expected_revision
      returning revision into saved_revision;
  end if;

  if saved_revision is null then
    raise sqlstate 'PT409' using message = 'Account archive revision conflict';
  end if;

  return saved_revision;
end;
$$;

revoke all on function public.save_account_archive(jsonb, bigint)
  from public, anon, authenticated;
grant execute on function public.save_account_archive(jsonb, bigint)
  to authenticated;

commit;
