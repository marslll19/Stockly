
-- STOCKLY V4: one private cloud workspace per authenticated account
create table if not exists public.stockly_workspaces (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"products":[],"sales":[],"movements":[]}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.stockly_workspaces enable row level security;
grant select, insert, update on public.stockly_workspaces to authenticated;
drop policy if exists "stockly_workspace_select_own" on public.stockly_workspaces;
create policy "stockly_workspace_select_own" on public.stockly_workspaces
for select to authenticated using (auth.uid() = user_id);
drop policy if exists "stockly_workspace_insert_own" on public.stockly_workspaces;
create policy "stockly_workspace_insert_own" on public.stockly_workspaces
for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "stockly_workspace_update_own" on public.stockly_workspaces;
create policy "stockly_workspace_update_own" on public.stockly_workspaces
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
alter table public.stockly_workspaces replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.stockly_workspaces;
exception when duplicate_object then null;
when undefined_object then null;
end $$;
