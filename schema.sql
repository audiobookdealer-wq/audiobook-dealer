create table public.products(id uuid primary key default gen_random_uuid(), title text not null, author text not null default '', kind text not null check(kind in ('book','bundle')), price_cents integer not null check(price_cents>=100), cover_url text, published boolean not null default false, rights_confirmed boolean not null default false, rights_notes text not null default '', object_keys text[] not null default '{}');
create table public.orders(id uuid primary key default gen_random_uuid(), email text not null, items jsonb not null, amount integer not null, stripe_session text unique, paid_at timestamptz, token uuid not null default gen_random_uuid(), expires_at timestamptz);
create table public.requests(id uuid primary key default gen_random_uuid(), email text not null, details text not null, created_at timestamptz default now());
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.requests enable row level security;
-- No public policies: only server-side service role can access these tables.
