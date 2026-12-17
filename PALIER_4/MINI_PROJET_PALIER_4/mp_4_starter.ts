const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const headers = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json" };

// TODO 1 : Appeler POST /rest/v1/rpc/router_alerte_voronoi_gist avec { lat_c: 4.0520, lng_c: 9.7090 }
// Extraire magasin_leader (index 0) et magasins_rayon_5km (4 attendus)

// TODO 2 : Charger GET /rest/v1/Alertes?select=id,statut_alerte,marque_concernee,piece_concernee
// Filtrer 'en_attente', 'reponse_*', 'réponse_*' et calculer reduction_cdc_pct (>= 70%)

// TODO 3 : Contrôler le manifeste durci (score_owasp_pct = 100) et insérer le bilan dans /rest/v1/AuditMatricePalier4
