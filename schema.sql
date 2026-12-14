-- Pegar completo en Supabase > SQL Editor > Run

create table public.deudores (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nombre text not null,
  tel text,
  monto numeric default 0,
  concepto text,
  activo boolean not null default true,
  enviado boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.ajustes (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  mensaje text
);

-- Cada usuaria ve y modifica solo sus propias filas
alter table public.deudores enable row level security;
alter table public.ajustes enable row level security;

create policy "solo lo mio" on public.deudores for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "solo lo mio" on public.ajustes for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
