DROP TABLE IF EXISTS public."AuditCdcSwintel" CASCADE;
DROP TABLE IF EXISTS public."Alertes" CASCADE;

CREATE TABLE public."Alertes" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  demandeur_id text not null,
  type_flux text not null default 'COMPTOIR',
  statut_alerte text not null default 'en_attente',
  marque_concernee text not null,
  piece_concernee text not null
);

CREATE TABLE public."AuditCdcSwintel" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  total_mutations int not null,
  mutations_transmises int not null,
  reduction_trafic_pct numeric not null
);

GRANT ALL ON public."Alertes", public."AuditCdcSwintel" TO anon, authenticated;
ALTER PUBLICATION supabase_realtime ADD TABLE public."Alertes";

INSERT INTO public."Alertes" (demandeur_id, statut_alerte, marque_concernee, piece_concernee) VALUES
  ('237690001', 'en_attente', 'Toyota', 'Plaquettes frein'),
  ('237690002', 'reponse_Ets_Kamga', 'Nissan', 'Amortisseur avant'),
  ('237690003', 'réponse_Auto_Akwa', 'Mercedes', 'Alternateur 120A'),
  ('237690004', 'cloture', 'Toyota', 'Radiateur'),
  ('237690005', 'cloture', 'Hyundai', 'Pompe à eau'),
  ('237690006', 'echec_stock', 'Toyota', 'Cardan'),
  ('237690007', 'annule', 'Nissan', 'Rotule'),
  ('237690008', 'cloture', 'Mercedes', 'Disques frein'),
  ('237690009', 'echec_stock', 'Toyota', 'Embrayage'),
  ('237690010', 'annule', 'Hyundai', 'Bougies');
