DROP TABLE IF EXISTS public."AuditCiCdAdr" CASCADE;
CREATE TABLE public."AuditCiCdAdr" (id uuid default gen_random_uuid() primary key, pipeline_jobs int, adr_valide boolean, sha256_artefact text);
GRANT ALL ON public."AuditCiCdAdr" TO anon, authenticated;
