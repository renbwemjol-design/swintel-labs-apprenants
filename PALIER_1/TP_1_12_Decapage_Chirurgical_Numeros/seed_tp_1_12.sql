DROP TABLE IF EXISTS public."AuditNumerosNettoyes" CASCADE;
DROP TABLE IF EXISTS public."AnnuaireBrutTerrain" CASCADE;

CREATE TABLE public."AnnuaireBrutTerrain" (
  id int primary key, boutique text not null, numero_brut text not null
);

CREATE TABLE public."AuditNumerosNettoyes" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  boutique text not null, numero_brut text not null, numero_e164 text null, statut_validation text not null
);

GRANT ALL ON public."AnnuaireBrutTerrain", public."AuditNumerosNettoyes" TO anon, authenticated;
INSERT INTO public."AnnuaireBrutTerrain" (id, boutique, numero_brut) VALUES
  (1, 'ORNY AUTO YABASSI', '+237 6 99-12-34-56'),
  (2, 'TOKO PIECES DOUALA', '00237 (677) 88.99.00'),
  (3, 'GARAGE AKWA NORD', '655 44 33 22'),
  (4, 'STAND FANTOME', '699-12'),
  (5, 'FOURNISSEUR PARIS', '+33 6 12 34 56 78');
