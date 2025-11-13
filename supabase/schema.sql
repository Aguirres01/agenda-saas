-- Schema simplificado (Postgres / Supabase)
create type role_type as enum ('owner','manager','pro','reception');
create type appt_status as enum ('solicitado','confirmado','reagendado','cancelado','no_show','concluido');

create table if not exists public.tenants (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  plan text default 'starter',
  created_at timestamptz default now()
);

create table if not exists public.user_tenants (
  user_id uuid not null,
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  role role_type not null default 'owner',
  primary key (user_id, tenant_id)
);

create table if not exists public.locations (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null,
  address text,
  timezone text default 'America/Araguaina',
  created_at timestamptz default now()
);

create table if not exists public.professionals (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  location_id uuid references public.locations(id) on delete set null,
  name text not null,
  bio text,
  skills text[],
  active boolean default true,
  created_at timestamptz default now()
);

create table if not exists public.schedules (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  professional_id uuid not null references public.professionals(id) on delete cascade,
  weekday int2 not null check (weekday between 0 and 6),
  start_time time not null,
  end_time time not null,
  breaks jsonb default '[]'::jsonb,
  exceptions jsonb default '[]'::jsonb,
  unique (professional_id, weekday)
);

create table if not exists public.services (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null,
  niche text,
  duration_min int not null check (duration_min > 0),
  price_cents int not null check (price_cents >= 0),
  category text,
  active boolean default true,
  created_at timestamptz default now()
);

create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null,
  whatsapp text not null,
  email text,
  birthday date,
  tags text[],
  consents jsonb default '{}'::jsonb,
  created_at timestamptz default now()
);

create table if not exists public.appointments (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  location_id uuid not null references public.locations(id) on delete restrict,
  professional_id uuid not null references public.professionals(id) on delete restrict,
  customer_id uuid not null references public.customers(id) on delete restrict,
  start_ts timestamptz not null,
  end_ts timestamptz not null,
  status appt_status not null default 'solicitado',
  origin text default 'web',
  notes text,
  created_at timestamptz default now()
);

create index if not exists idx_appointments_tenant_start on public.appointments (tenant_id, start_ts);
create index if not exists idx_customers_tenant_whatsapp on public.customers (tenant_id, whatsapp);
