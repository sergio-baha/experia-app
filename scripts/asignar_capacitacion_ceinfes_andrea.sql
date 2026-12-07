-- Asigna a la tutora Andrea Fernanda Buitrago Roa (andrea.buitrago2@ceinfes.com,
-- rol instructor) los cursos del producto Capacitación CEINFES, para que vea el
-- panel "📋 Capacitación CEINFES" y pueda crear grupos y proyectar los QR.
-- Solo da el acceso (user_courses): un tutor no necesita matrícula ni progreso.
-- Correr completo en el SQL Editor de Supabase.
insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'andrea.buitrago2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'andrea.buitrago2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes';
