const rawUrl = Deno.env.get("SUPABASE_URL") ?? "VOTRE_SUPABASE_URL";
const supabaseUrl = rawUrl.replace(/\/rest\/v1\/?$/, "");
const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY") ?? "VOTRE_SUPABASE_ANON_KEY";

// TODO 1 : Rédiger l'invite Few-Shot Camp Yabassi (strictement <= 220 tokens BPE)
export const SYSTEM_PROMPT_YABASSI = `Ici Camp Yabassi...`;

export function estimerTokensBPE(texte: string): number {
  // TODO 1b : Estimer le nombre de tokens BPE (~1 token pour 4 caractères ou découpage sous-mots)
  return texte.length;
}

export function extraireEtBlindageJSON(
  rawWhisper: string,
  tailleOctets: number,
): { marque: string; piece: string } {
  // TODO 2 : Rejeter si tailleOctets < 2048 ('REJET_AUDIO_COURT'), parser JSON via regex,
  // et valider contre une Allowlist (repli sur 'Toutes marques' et 'Pièce générale')
  return { marque: "Toutes marques", piece: "Pièce générale" };
}

async function executerAuditContexteWhisper() {
  // TODO 3 : GET /rest/v1/CorpusVocalYabassi?select=*, mesurer performance.now() (< 5ms),
  // calculer wer_pct et POST chaque résultat dans public."AuditContexteWhisper"
  console.log("Audit contexte Whisper non implémenté.");
}

if (import.meta.main) await executerAuditContexteWhisper();
