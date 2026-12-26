alter table public.products
    add column if not exists usage_note text not null default '';
