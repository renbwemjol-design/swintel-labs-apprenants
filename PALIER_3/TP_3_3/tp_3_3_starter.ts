const rawUrl = Deno.env.get("SUPABASE_URL") ?? "VOTRE_SUPABASE_URL";
const supabaseUrl = rawUrl.replace(/\/rest\/v1\/?$/, "");
const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY") ?? "VOTRE_SUPABASE_ANON_KEY";

export function distanceLevenshtein(a: string, b: string): number {
  // TODO 1a : Implémenter nativement la récurrence de Wagner-Fischer O(m * n)
  return Math.max(a.length, b.length);
}

export function similariteNormalisee(a: string, b: string): number {
  // TODO 1b : S(a, b) = 1 - d_L(a, b) / max(|a|, |b|) dans [0, 1]
  return 0;
}

export function classifierTranscriptionFloue(
  transcription: string,
): { marque: string; piece: string; score_confiance: number } {
  // TODO 2 : Normaliser (NFD), résoudre le jargon ('toyo'->'Toyota', 'benzo'->'Mercedes',
  // 'fesse de lezard'->'Feu arrière'), puis projeter les jetons via similariteNormalisee >= 0.65
  return { marque: "Toutes marques", piece: "Pièce générale", score_confiance: 0 };
}

async function executerAuditClassificationFloue() {
  // TODO 3 : GET /rest/v1/TranscriptionsFlouesYabassi?select=*, mesurer performance.now() (< 10ms)
  // et POST chaque résultat dans public."AuditClassificationFloue"
  console.log("Audit classification floue non implémenté.");
}

if (import.meta.main) await executerAuditClassificationFloue();
