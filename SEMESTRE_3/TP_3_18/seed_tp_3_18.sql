DROP TABLE IF EXISTS public."AuditCyberSoc" CASCADE;
CREATE TABLE public."AuditCyberSoc" (id uuid default gen_random_uuid() primary key, algorithme_aead text, attaques_bloquees int, alerte_siem_statut text);
GRANT ALL ON public."AuditCyberSoc" TO anon, authenticated;
