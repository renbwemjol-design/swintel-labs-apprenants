import 'dart:convert';
import 'dart:io';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

Future<int> mesurerRequeteBrute(HttpClient client) async {
  // TODO 1 : GET /rest/v1/AlertesBench?select=* et retourner utf8.encode(body).length
  return 0;
}

Future<Map<String, dynamic>> mesurerRequeteChirurgicale(HttpClient client) async {
  // TODO 2 : GET /rest/v1/AlertesBench?select=statut_alerte&order=created_at.desc&limit=1
  // avec header Accept: application/vnd.pgrst.object+json -> retourner {'octets': ..., 'statut': ...}
  return {'octets': 0, 'statut': ''};
}

Future<void> executerBenchmarkReveil() async {
  // TODO 3 : Calculer reduction = (1 - chirurgical / brut) * 100 et insérer dans AuditBenchmarkReseau
  print('Benchmark non implémenté.');
}

void main() async { await executerBenchmarkReveil(); }
