DROP TABLE IF EXISTS public."AuditNettoyageLexical" CASCADE;
DROP TABLE IF EXISTS public."TranscriptionsBrutesWhisper" CASCADE;

CREATE TABLE public."TranscriptionsBrutesWhisper" (
  id int primary key, transcription_brute text not null
);

CREATE TABLE public."AuditNettoyageLexical" (
  id uuid not null default gen_random_uuid() primary key, created_at timestamptz not null default now(),
  transcription_brute text not null, marque_canonique text not null, piece_canonique text not null, duree_ms numeric not null
);

GRANT ALL ON public."TranscriptionsBrutesWhisper", public."AuditNettoyageLexical" TO anon, authenticated;
INSERT INTO public."TranscriptionsBrutesWhisper" (id, transcription_brute) VALUES
  (1, 'Bonjour chef, je cherche un AMORTISEUR avant pour TOYOTA Hilux'),
  (2, 'Ici Camp Yabassi, besoin cremaillère assistée MERCEDES C220'),
  (3, 'Gars il me faut un amotiseur arrière urgent'),
  (4, 'Allo bonjour vous avez des plaquettes de frein ?'),
  (5, '   ');
