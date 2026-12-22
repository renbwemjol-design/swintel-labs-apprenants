const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const headers = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json" };
const workflowYaml = "jobs:\n  lint:\n  unit-tests:\n  owasp-scan:\n  package-sha256:";
const adrDoc = "## Contexte\nLatence Haversine\n## Decision\nPostGIS GIST + HNSW\n## Consequences\n< 5ms";
// TODO 1 : Compter les 4 jobs obligatoires, vérifier ADR complet (Contexte + Decision + Consequences) et calculer SHA-256
// TODO 2 : Insérer { pipeline_jobs, adr_valide, sha256_artefact } dans /rest/v1/AuditCiCdAdr
