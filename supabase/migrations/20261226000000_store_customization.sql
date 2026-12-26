alter table public.products
    add column if not exists colors jsonb not null default '[]'::jsonb,
    add column if not exists size_chart jsonb not null default '{}'::jsonb;

create table if not exists public.store_settings (
    id text primary key,
    settings jsonb not null default '{}'::jsonb,
    updated_at timestamptz not null default now()
);

alter table public.store_settings enable row level security;

drop policy if exists "Store settings are readable by everyone" on public.store_settings;
create policy "Store settings are readable by everyone"
    on public.store_settings for select
    using (true);

drop policy if exists "Admins can manage store settings" on public.store_settings;
create policy "Admins can manage store settings"
    on public.store_settings for all
    using (exists (select 1 from public.admins where admins.user_id = auth.uid()))
    with check (exists (select 1 from public.admins where admins.user_id = auth.uid()));
