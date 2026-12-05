create table if not exists public.pw_bpm_map_state (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.pw_bpm_map_state enable row level security;

drop policy if exists "PW BPM can read shared map" on public.pw_bpm_map_state;
create policy "PW BPM can read shared map"
  on public.pw_bpm_map_state
  for select
  to anon, authenticated
  using (true);

drop policy if exists "PW BPM can insert shared map" on public.pw_bpm_map_state;
create policy "PW BPM can insert shared map"
  on public.pw_bpm_map_state
  for insert
  to anon, authenticated
  with check (true);

drop policy if exists "PW BPM can update shared map" on public.pw_bpm_map_state;
create policy "PW BPM can update shared map"
  on public.pw_bpm_map_state
  for update
  to anon, authenticated
  using (true)
  with check (true);
