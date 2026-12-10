-- Asigna a Andrea Albornoz (andrea.albornoz2@ceinfes.com) el curso
-- «Capacitación Simulacros EB y DB — Ejecutivos comerciales» (migración 0100),
-- para que vea el panel "📋 Capacitación CEINFES" y pueda crear grupos y QR.
--
-- El panel solo lo ven tutores y admin: si la cuenta fuera de estudiante, la pasa
-- a instructor (no toca a un instructor ni a un admin). La protección de roles se
-- apaga y se vuelve a encender en el mismo bloque.
--
-- Requiere 0100. Correr completo en el SQL Editor de Supabase.

alter table public.profiles disable trigger trg_guard_profile_privileged;
update public.profiles set role = 'instructor'
 where lower(email) = 'andrea.albornoz2@ceinfes.com' and role = 'student';
alter table public.profiles enable trigger trg_guard_profile_privileged;

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'andrea.albornoz2@ceinfes.com'
   and c.name = 'Capacitación Simulacros EB y DB — Ejecutivos comerciales'
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: rol y curso activo
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'andrea.albornoz2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes';
