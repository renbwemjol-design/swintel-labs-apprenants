const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const headers = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json" };

// TODO 1 : Retourner true uniquement si statut === 'en_attente' ou commence par 'reponse_' / 'réponse_'
function estMutationEligible(statut: string): boolean {
  return false;
}

// TODO 2 : Charger les 10 alertes depuis /rest/v1/Alertes?select=id,statut_alerte,marque_concernee,piece_concernee
// Filtrer avec estMutationEligible, calculer le % de réduction de trafic (>= 70%) et afficher le bilan

// TODO 3 : Insérer { total_mutations, mutations_transmises, reduction_trafic_pct } dans /rest/v1/AuditCdcSwintel
