DROP TABLE IF EXISTS public."Alertes" CASCADE;
CREATE TABLE public."Alertes" (
  id uuid not null default gen_random_uuid() primary key,
  demandeur_id text not null,
  piece_concernee text not null,
  statut_alerte text not null default 'en_attente'
);
GRANT ALL ON public."Alertes" TO anon, authenticated;
INSERT INTO public."Alertes" (id, demandeur_id, piece_concernee, statut_alerte) VALUES
  ('11111111-1111-1111-1111-111111111111', 'courtier_kamga', 'Amortisseur avant Toyota', 'en_attente'),
  ('22222222-2222-2222-2222-222222222222', 'courtier_akwa', 'Crémailère Nissan', 'en_attente');
ALTER TABLE public."Alertes" ENABLE ROW LEVEL SECURITY;
CREATE POLICY "lecture_publique_alertes" ON public."Alertes" FOR SELECT USING (true);
CREATE POLICY "isolation_update_courtier" ON public."Alertes" FOR UPDATE
  USING (demandeur_id = coalesce(nullif(current_setting('request.headers', true)::json->>'x-courtier-id', ''), ''));
