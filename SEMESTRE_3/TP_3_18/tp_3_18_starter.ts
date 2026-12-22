const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const headers = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json" };
const logsApi = ["GET /Magasins 200", "PATCH /Alertes?id=other IDOR_403", "POST /auth JWT_ALG_NONE_401", "GET /Alertes?q='OR_1=1 SQLI_403"];
// TODO 1 : Chiffrer "SECRET_MOMO_237" via crypto.subtle (AES-GCM 256) et filtrer les attaques bloquées (3 attendues)
// TODO 2 : Insérer { algorithme_aead, attaques_bloquees, alerte_siem_statut } dans /rest/v1/AuditCyberSoc
