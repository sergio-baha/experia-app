-- Asigna a Claudia Gacharná (claudia.gacharna2@ceinfes.com) los cursos del
-- producto Capacitación CEINFES (Uppie HSE y, si ya corrió 0098, los dos de MAPA),
-- para que vea el panel "📋 Capacitación CEINFES" y pueda crear grupos y
-- proyectar los QR. Solo da el acceso (user_courses).
--
-- ⚠️ Su única cuenta («Claudia Gacharna (prueba)») tiene rol STUDENT. El panel
-- solo lo ven tutores (instructor) y admin: con rol student el acceso no le
-- muestra nada. Si esa es la cuenta con la que va a dirigir la capacitación,
-- quita el comentario del UPDATE de abajo (deja de entrar como estudiante).
--
-- Correr completo en el SQL Editor de Supabase.

-- update public.profiles set role = 'instructor'
--  where lower(email) = 'claudia.gacharna2@ceinfes.com';

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'claudia.gacharna2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'claudia.gacharna2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes';
