DROP TABLE IF EXISTS public."AuditDeploiementCiCd" CASCADE;

CREATE TABLE public."AuditDeploiementCiCd" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  version_release text not null,
  archive_nom text not null,
  empreinte_sha256 text not null,
  taille_octets bigint not null,
  statut_pipeline text not null
);

GRANT ALL ON public."AuditDeploiementCiCd" TO anon, authenticated;
