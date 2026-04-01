-- ═══════════════════════════════════════════════════════════════
--  ZERNIA — SETUP DE SUPABASE
--  Ejecuta este SQL en: Supabase → SQL Editor → New Query
-- ═══════════════════════════════════════════════════════════════

-- 1. TABLA DE PERFILES
create table if not exists public.profiles (
  id               uuid primary key references auth.users(id) on delete cascade,
  email            text not null,
  hobba_user       text not null,
  region           text not null,
  fecha_nacimiento date,
  rango            text not null default 'ciudadano',
  rol_descripcion  text default '',
  estado           text not null default 'pendiente',
  created_at       timestamptz default now()
);

-- 2. TABLA DE NOTICIAS (solo mod/dev pueden publicar)
create table if not exists public.noticias (
  id         bigint generated always as identity primary key,
  titulo     text not null,
  cuerpo     text not null,
  autor_id   uuid references public.profiles(id) on delete set null,
  autor_hobba text,
  created_at timestamptz default now()
);

-- 3. TABLA DE HILOS DEL FORO
create table if not exists public.hilos (
  id         bigint generated always as identity primary key,
  titulo     text not null,
  cuerpo     text not null,
  autor_id   uuid references public.profiles(id) on delete set null,
  autor_hobba text,
  region     text,
  created_at timestamptz default now()
);

-- 4. TABLA DE RESPUESTAS DEL FORO
create table if not exists public.respuestas (
  id       bigint generated always as identity primary key,
  hilo_id  bigint references public.hilos(id) on delete cascade,
  cuerpo   text not null,
  autor_id uuid references public.profiles(id) on delete set null,
  autor_hobba text,
  created_at timestamptz default now()
);

-- 5. SEGURIDAD
alter table public.profiles  enable row level security;
alter table public.noticias   enable row level security;
alter table public.hilos      enable row level security;
alter table public.respuestas enable row level security;

-- Política general: acceso total para usuarios autenticados
create policy "Acceso autenticado" on public.profiles  for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
create policy "Acceso autenticado" on public.noticias  for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
create policy "Acceso autenticado" on public.hilos     for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
create policy "Acceso autenticado" on public.respuestas for all using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');

-- ═══════════════════════════════════════════════════════════════
--  PASO FINAL: Crear tu cuenta de Developer
--  1. Regístrate desde login.html
--  2. Ve a Supabase → Table Editor → profiles
--  3. Cambia rango → developer  y  estado → aceptado
-- ═══════════════════════════════════════════════════════════════
