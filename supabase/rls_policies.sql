alter table public.tenants enable row level security;
alter table public.user_tenants enable row level security;
alter table public.locations enable row level security;
alter table public.professionals enable row level security;
alter table public.schedules enable row level security;
alter table public.services enable row level security;
alter table public.customers enable row level security;
alter table public.appointments enable row level security;

create or replace function public.user_in_tenant(row_tenant uuid)
returns boolean language sql stable as $$
  select exists (
    select 1
    from public.user_tenants ut
    where ut.user_id = auth.uid()
      and ut.tenant_id = row_tenant
  );
$$;

create policy tenant_select_appointments on public.appointments
for select to authenticated
using (public.user_in_tenant(tenant_id));

create policy tenant_write_appointments on public.appointments
for all to authenticated
using (public.user_in_tenant(tenant_id))
with check (public.user_in_tenant(tenant_id));
