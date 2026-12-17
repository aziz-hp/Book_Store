-- Run this in Supabase Dashboard → SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.books (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  author text not null,
  price numeric(10,2) not null check (price >= 0),
  category text not null,
  preorder boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  items jsonb not null,
  total numeric(10,2) not null check (total >= 0),
  status text not null default 'pending',
  created_at timestamptz not null default now()
);
create table if not exists public.subscribers (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  created_at timestamptz not null default now()
);
alter table public.books enable row level security;
alter table public.orders enable row level security;
alter table public.subscribers enable row level security;
-- Public browsing. Admin writes should use an authenticated Supabase account.
drop policy if exists "Books are visible to everyone" on public.books;
create policy "Books are visible to everyone" on public.books for select using (true);
drop policy if exists "Authenticated admins manage books" on public.books;
create policy "Authenticated admins manage books" on public.books for all to authenticated using (true) with check (true);
-- Let the storefront submit an order and newsletter signup without exposing table reads.
drop policy if exists "Anyone can submit an order" on public.orders;
create policy "Anyone can submit an order" on public.orders for insert to anon, authenticated with check (true);
drop policy if exists "Authenticated admins read orders" on public.orders;
create policy "Authenticated admins read orders" on public.orders for select to authenticated using (true);
drop policy if exists "Anyone can subscribe" on public.subscribers;
create policy "Anyone can subscribe" on public.subscribers for insert to anon, authenticated with check (true);
drop policy if exists "Authenticated admins read subscribers" on public.subscribers;
create policy "Authenticated admins read subscribers" on public.subscribers for select to authenticated using (true);
