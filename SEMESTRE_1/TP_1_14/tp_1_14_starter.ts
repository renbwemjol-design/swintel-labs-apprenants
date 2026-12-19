const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const baseHeaders = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json", Prefer: "return=representation" };

// TEST 1 : Envoyer PATCH sur /rest/v1/Alertes?id=eq.11111111-1111-1111-1111-111111111111
// avec en-tête "x-courtier-id": "courtier_akwa" -> vérifier que le tableau JSON retourné a length === 0

// TEST 2 : Envoyer PATCH sur /rest/v1/Alertes?id=eq.11111111-1111-1111-1111-111111111111
// avec en-tête "x-courtier-id": "courtier_kamga" -> vérifier que le tableau JSON retourné a length === 1

// TEST 3 : Afficher le bilan des 2 tests et appeler Deno.exit(1) si une assertion échoue
