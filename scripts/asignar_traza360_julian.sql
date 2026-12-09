-- Asigna a Julián Bedoya (julian.bedoya@ceinfes.com) los dos cursos de TRAZA 360°
-- (Comercial y Consultoría, migración 0099) para que vea el panel
-- "📋 Capacitación CEINFES" y pueda crear grupos y proyectar los QR.
--
-- ⚠️ Su cuenta tiene rol STUDENT y el panel solo lo ven tutores (instructor) y
-- admin, por eso el script la pasa a instructor. La protección de roles
-- (trg_guard_profile_privileged) solo deja hacerlo a un admin con sesión; en el
-- SQL Editor se apaga y se vuelve a encender en el mismo bloque. Si no quieres
-- cambiarle el rol, borra esas tres líneas.
--
-- Requiere 0099. Correr completo en el SQL Editor de Supabase.

alter table public.profiles disable trigger trg_guard_profile_privileged;
update public.profiles set role = 'instructor' where lower(email) = 'julian.bedoya@ceinfes.com';
alter table public.profiles enable trigger trg_guard_profile_privileged;

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'julian.bedoya@ceinfes.com'
   and c.name like 'Capacitación TRAZA 360°%'
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: rol instructor y los dos cursos activos
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'julian.bedoya@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes';
