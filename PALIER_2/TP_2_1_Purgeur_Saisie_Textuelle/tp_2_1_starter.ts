const rawUrl = Deno.env.get("SUPABASE_URL") ?? "VOTRE_SUPABASE_URL";
const supabaseUrl = rawUrl.replace(/\/rest\/v1\/?$/, "");
const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY") ?? "VOTRE_SUPABASE_ANON_KEY";

export function normaliserUnicodeNFD(brut: string): string {
  // TODO 1 : .toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "") + nettoyage espaces
  return brut;
}

export function extraireEntitesAuto(brut: string): { marque: string; piece: string } {
  // TODO 2 : Utiliser normaliserUnicodeNFD et un dictionnaire de synonymes (amortiseur/amotiseur -> Amortisseur, etc.)
  return { marque: "Toutes marques", piece: "Pièce générale" };
}

async function executerPurgeLexicale() {
  // TODO 3 : GET /rest/v1/TranscriptionsBrutesWhisper?select=*, mesurer performance.now() (< 15ms) et POST AuditNettoyageLexical
  console.log("Purge lexicale non implémentée.");
}

if (import.meta.main) await executerPurgeLexicale();
