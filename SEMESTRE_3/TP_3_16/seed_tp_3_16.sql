DROP TABLE IF EXISTS public."AuditMcpRagas" CASCADE;
CREATE TABLE public."AuditMcpRagas" (id uuid default gen_random_uuid() primary key, outil_appele text, faithfulness numeric, answer_relevance numeric, verdict_ragas text);
GRANT ALL ON public."AuditMcpRagas" TO anon, authenticated;
