DROP TABLE IF EXISTS public."AuditProxyEdge" CASCADE;
DROP TABLE IF EXISTS public."RequetesProxySimulateur" CASCADE;

CREATE TABLE public."RequetesProxySimulateur" (
  id int primary key,
  origin_header text,
  device_id text not null,
  delta_timestamp_sec int not null,
  signature_valide boolean not null,
  code_http_attendu int not null,
  motif_attendu text not null
);

CREATE TABLE public."AuditProxyEdge" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  requete_id int not null,
  device_id text not null,
  code_http_obtenu int not null,
  motif_decision text not null,
  duree_ms numeric not null
);

GRANT ALL ON public."RequetesProxySimulateur", public."AuditProxyEdge" TO anon, authenticated;

INSERT INTO public."RequetesProxySimulateur" (id, origin_header, device_id, delta_timestamp_sec, signature_valide, code_http_attendu, motif_attendu) VALUES
  (1, null, '237699001122', 0, true, 200, 'AUTORISE_APK'),
  (2, 'https://swintel.cm', '237699001122', -5, true, 200, 'AUTORISE_ADMIN'),
  (3, 'https://example.com', '237699001122', 0, true, 403, 'CORS_DENIED'),
  (4, null, '237699001122', -120, true, 401, 'REPLAY_EXPIRED'),
  (5, null, '237655443322', 0, false, 401, 'INVALID_HMAC'),
  (6, null, '237600000000', 0, true, 403, 'DEVICE_NOT_ENROLLED');
