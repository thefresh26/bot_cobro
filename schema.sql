-- Pegar en Supabase > SQL Editor > Run.
-- ANTES de ejecutarlo, cambia CAMBIA_ESTA_CLAVE por una clave larga (solo letras y numeros,
-- minimo 20 caracteres). Hazlo en el editor de Supabase, sin guardar la clave en este archivo.

create table public.deudores (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  tel text,
  monto numeric default 0,
  concepto text,
  activo boolean not null default true,
  enviado boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.ajustes (
  id int primary key default 1 check (id = 1),
  mensaje text
);

-- Sin login: la pagina manda la clave en un encabezado y la base de datos la verifica.
create function public.clave_ok() returns boolean
language sql stable as $$
  select coalesce(current_setting('request.headers', true)::json ->> 'x-clave', '') = 'CAMBIA_ESTA_CLAVE'
$$;

alter table public.deudores enable row level security;
alter table public.ajustes enable row level security;

create policy "con clave" on public.deudores for all to anon
  using (public.clave_ok()) with check (public.clave_ok());
create policy "con clave" on public.ajustes for all to anon
  using (public.clave_ok()) with check (public.clave_ok());

grant select, insert, update, delete on public.deudores, public.ajustes to anon;
