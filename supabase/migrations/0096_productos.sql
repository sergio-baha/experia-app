-- 0096 · Productos: un nivel por encima de los cursos (dic 2026)
--
-- Producto → cursos → módulos. Productos iniciales:
--   · genia                 GenIA — cursos de capacitación de la plataforma (MOOC)
--   · semana-capacitacion   Semana de capacitación — cursos de temática para estudiantes
--   · capacitacion-docente  Capacitación docente — por ahora, los cursos de DCE
--
-- El producto se asigna al CURSO BASE. Las copias por colegio y las plantillas
-- (parent_course_id) siguen a su curso base: un trigger les copia el producto al
-- crearlas y cuando cambia el del curso base. El frontend también lo resuelve por
-- el curso base, así que una copia desalineada no se ve distinta.
--
-- No cambia el acceso: un estudiante sigue viendo un curso por user_courses. El
-- producto solo ordena y agrupa (Admin → Cursos, Admin → Usuarios, "Elige tu
-- curso" y el selector de sala).
--
-- Idempotente. Ejecutar manual en el SQL Editor.

create table if not exists public.products (
  id          text primary key,                 -- slug estable: 'genia', 'semana-capacitacion'…
  name        text not null,
  description text,
  icon        text,                             -- emoji
  color       text default '#E8732C',
  sort_order  int  not null default 0,
  is_active   boolean not null default true,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

alter table public.products enable row level security;

drop policy if exists products_read on public.products;
create policy products_read on public.products
  for select to authenticated using (true);

drop policy if exists products_admin_all on public.products;
create policy products_admin_all on public.products
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

insert into public.products (id, name, description, icon, color, sort_order) values
  ('genia',                'GenIA',                  'Cursos de capacitación de la plataforma (MOOC).',          '🤖', '#7C3AED', 1),
  ('semana-capacitacion',  'Semana de capacitación', 'Cursos de temática para estudiantes, con clase en vivo.', '🎒', '#E8732C', 2),
  ('capacitacion-docente', 'Capacitación docente',   'Formación de docentes. Por ahora, los cursos de DCE.',    '👩‍🏫', '#0D9488', 3)
on conflict (id) do nothing;

alter table public.courses
  add column if not exists product_id text references public.products(id) on delete set null;
create index if not exists courses_product_id_idx on public.courses (product_id);

-- ── Clasificación inicial de los cursos BASE que aún no tienen producto ──
--   con tema inmersivo                   → Semana de capacitación
--   DCE / Diseño Centrado en la Experiencia → Capacitación docente
--   el resto (GenIA, MOOC…)              → GenIA
-- Revisar la tabla del final y corregir a mano en Admin → Cursos lo que no cuadre.
update public.courses c
   set product_id = case
     when c.theme is not null then 'semana-capacitacion'
     when c.name ~* '(\mDCE\M|dise[ñn]o centrado)' then 'capacitacion-docente'
     else 'genia'
   end
 where c.parent_course_id is null
   and c.product_id is null;

-- Copias por colegio y plantillas: el producto de su curso base.
update public.courses c
   set product_id = b.product_id
  from public.courses b
 where c.parent_course_id = b.id
   and c.product_id is distinct from b.product_id;

-- ── Las copias siguen a su curso base ──
create or replace function public.courses_inherit_product()
returns trigger language plpgsql as $$
begin
  if new.parent_course_id is not null then
    select b.product_id into new.product_id from public.courses b where b.id = new.parent_course_id;
  end if;
  return new;
end $$;

drop trigger if exists courses_inherit_product on public.courses;
create trigger courses_inherit_product
  before insert or update of parent_course_id, product_id on public.courses
  for each row execute function public.courses_inherit_product();

create or replace function public.courses_propagate_product()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  update public.courses set product_id = new.product_id
   where parent_course_id = new.id
     and product_id is distinct from new.product_id;
  return null;
end $$;

drop trigger if exists courses_propagate_product on public.courses;
create trigger courses_propagate_product
  after update of product_id on public.courses
  for each row when (new.parent_course_id is null and old.product_id is distinct from new.product_id)
  execute function public.courses_propagate_product();

-- Verificación: cada curso base con su producto.
select p.sort_order, p.name as producto, c.name as curso, c.theme, c.is_active
  from public.courses c
  left join public.products p on p.id = c.product_id
 where c.parent_course_id is null
 order by p.sort_order nulls last, c.name;
