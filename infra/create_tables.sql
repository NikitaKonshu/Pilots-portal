create extension if not exists "pgcrypto";

create table if not exists public.pilots (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  call_sign text not null unique,
  rank text,
  base_icao text,
  verified boolean not null default false,
  verification_code text,
  verification_requested_at timestamptz,
  owner_user_id uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);