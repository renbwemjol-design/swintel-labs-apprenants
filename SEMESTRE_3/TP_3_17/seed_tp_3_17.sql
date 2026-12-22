DROP TABLE IF EXISTS public."AuditIacOtel" CASCADE;
CREATE TABLE public."AuditIacOtel" (id uuid default gen_random_uuid() primary key, ressources_terraform int, latence_p99_ms numeric, budget_finops_ok boolean);
GRANT ALL ON public."AuditIacOtel" TO anon, authenticated;
