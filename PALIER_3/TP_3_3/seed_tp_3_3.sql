DROP TABLE IF EXISTS public."AuditClassificationFloue" CASCADE;
DROP TABLE IF EXISTS public."TranscriptionsFlouesYabassi" CASCADE;

CREATE TABLE public."TranscriptionsFlouesYabassi" (
  id int primary key,
  transcription_whisper text not null,
  marque_attendue text not null,
  piece_attendue text not null
);

CREATE TABLE public."AuditClassificationFloue" (
  id uuid not null default gen_random_uuid() primary key,
  created_at timestamptz not null default now(),
  transcription_id int not null,
  marque_resolue text not null,
  piece_resolue text not null,
  score_confiance numeric not null,
  duree_ms numeric not null
);

GRANT ALL ON public."TranscriptionsFlouesYabassi", public."AuditClassificationFloue" TO anon, authenticated;

INSERT INTO public."TranscriptionsFlouesYabassi" (id, transcription_whisper, marque_attendue, piece_attendue) VALUES
  (1, 'Chef il me faut cremaier assistee pour Toyo Hilux', 'Toyota', 'Crémaillère'),
  (2, 'Gars besoin amotiseur avant Mercedez C220 urgent', 'Mercedes', 'Amortisseur'),
  (3, 'Tu as un kardan arriere pour Nizan Patrol ?', 'Nissan', 'Cardan'),
  (4, 'Cherche fesse de lezard pour Benzo', 'Mercedes', 'Feu arrière'),
  (5, 'Vous avez des plakettes de frin ?', 'Toutes marques', 'Plaquettes de frein'),
  (6, 'Allo bonjour comment va la famille au quartier ?', 'Toutes marques', 'Pièce générale');
