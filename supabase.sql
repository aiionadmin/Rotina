-- Rotina Quest: cole no SQL Editor do Supabase e execute uma vez.
create table if not exists public.rotina_estado (
  sync_key text primary key check (length(sync_key) between 12 and 64),
  state jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.rotina_estado enable row level security;
revoke all on public.rotina_estado from anon, authenticated;

create or replace function public.rq_get(p_key text)
returns jsonb language sql security definer set search_path = public, pg_temp as $$
  select state from public.rotina_estado where sync_key = p_key;
$$;

create or replace function public.rq_set(p_key text, p_state jsonb)
returns timestamptz language plpgsql security definer set search_path = public, pg_temp as $$
declare t timestamptz;
begin
  if p_key is null or length(p_key) < 12 or length(p_key) > 64 then raise exception 'codigo invalido'; end if;
  if pg_column_size(p_state) > 512000 then raise exception 'estado grande demais'; end if;
  insert into public.rotina_estado(sync_key, state, updated_at) values (p_key, p_state, now())
  on conflict (sync_key) do update set state = excluded.state, updated_at = now()
  returning updated_at into t;
  return t;
end $$;

revoke all on function public.rq_get(text) from public;
revoke all on function public.rq_set(text, jsonb) from public;
grant execute on function public.rq_get(text) to anon, authenticated;
grant execute on function public.rq_set(text, jsonb) to anon, authenticated;
