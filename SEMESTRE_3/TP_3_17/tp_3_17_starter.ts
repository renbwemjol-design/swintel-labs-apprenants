const SUPABASE_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
const headers = { apikey: SUPABASE_ANON_KEY, Authorization: `Bearer ${SUPABASE_ANON_KEY}`, "Content-Type": "application/json" };
const tfPlan = ["aws_vpc.swintel", "aws_subnet.douala_a", "aws_iam_role.edge_exec", "aws_s3_bucket.audios_archive"];
// TODO 1 : Compter tfPlan.length (4), vérifier latenceP99 = 84.5 (< 150) et coutMensuel = 38.0 (<= 50)
// TODO 2 : Insérer { ressources_terraform, latence_p99_ms, budget_finops_ok } dans /rest/v1/AuditIacOtel
