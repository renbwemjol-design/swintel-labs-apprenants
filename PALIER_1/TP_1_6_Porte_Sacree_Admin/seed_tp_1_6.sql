DROP TABLE IF EXISTS public."AuditAccesAdmin" CASCADE;
DROP TABLE IF EXISTS public."AdminConfig" CASCADE;

CREATE TABLE public."AdminConfig" (
  id int primary key, salt text not null, pin_hash text not null
);

CREATE TABLE public."AuditAccesAdmin" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamp with time zone not null default now(),
  terminal_id text not null, resultat text not null, tentatives_cumulees int not null
);

GRANT ALL ON public."AdminConfig", public."AuditAccesAdmin" TO anon, authenticated;
INSERT INTO public."AdminConfig" (id, salt, pin_hash)
VALUES (1, 'SWINTEL_CM_2026', '');
