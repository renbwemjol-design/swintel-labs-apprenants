const rawUrl = Deno.env.get("SUPABASE_URL") ?? "VOTRE_SUPABASE_URL";
const supabaseUrl = rawUrl.replace(/\/rest\/v1\/?$/, "");
const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY") ?? "VOTRE_SUPABASE_ANON_KEY";

const ALLOWED_ORIGINS = new Set(["https://swintel.cm", "http://localhost:3000"]);
const FLOTTE_ACTIVE = new Set(["237699001122", "237655443322"]);

export function validerOrigineCORS(origin: string | null): boolean {
  // TODO 1 : Autoriser si origin === null (APK mobile natif) OU si origin est dans ALLOWED_ORIGINS
  return false;
}

export function evaluerRequeteMultiTenant(req: {
  origin_header: string | null;
  device_id: string;
  delta_timestamp_sec: number;
  signature_valide: boolean;
}): { code: number; motif: string } {
  // TODO 2 : Ordre Fail-Fast (< 2ms) :
  // 1. CORS -> 403 'CORS_DENIED'
  // 2. |delta_timestamp_sec| > 60 -> 401 'REPLAY_EXPIRED'
  // 3. !signature_valide -> 401 'INVALID_HMAC'
  // 4. !FLOTTE_ACTIVE.has(device_id) -> 403 'DEVICE_NOT_ENROLLED'
  // 5. Sinon -> 200 ('AUTORISE_ADMIN' si origin_header !== null sinon 'AUTORISE_APK')
  return { code: 500, motif: "NON_IMPLEMENTE" };
}

async function executerAuditProxyEdge() {
  // TODO 3 : GET /rest/v1/RequetesProxySimulateur?select=*, mesurer performance.now() (< 2ms)
  // et POST chaque décision dans public."AuditProxyEdge"
  console.log("Audit proxy Edge non implémenté.");
}

if (import.meta.main) await executerAuditProxyEdge();
