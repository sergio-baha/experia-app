-- «Capacitación Simulacros EB y DB — Consultores» (0104) es para Andrea Albornoz
-- y Katherine Bustos, no para Andrea Buitrago (a quien 0104 se lo había dado).
-- Da acceso a las dos y se lo quita a Andrea Buitrago (no borra nada: solo
-- desactiva su acceso). Correr completo en el SQL Editor de Supabase.

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) in ('andrea.albornoz2@ceinfes.com', 'yeimy.bustos2@ceinfes.com')
   and c.name = 'Capacitación Simulacros EB y DB — Consultores'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

update public.user_courses uc
   set is_active = false
  from public.profiles p, public.courses c
 where uc.user_id = p.id and uc.course_id = c.id
   and lower(p.email) = 'andrea.buitrago2@ceinfes.com'
   and c.name = 'Capacitación Simulacros EB y DB — Consultores';

-- Verificación: Albornoz y Bustos activas, Buitrago inactiva
select p.email, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.name = 'Capacitación Simulacros EB y DB — Consultores'
 order by p.email;
