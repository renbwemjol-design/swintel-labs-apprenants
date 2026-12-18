import 'dart:convert';
import 'dart:io';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';
int tentativesEchouees = 0;

String calculerEmpreintePin(String salt, String pin) {
  // TODO 1 : Calculer une empreinte déterministe salée (ex: FNV-1a 32 bits sur '$salt:$pin')
  return 'HASH_0';
}

Future<bool> tenterAccesAdmin(String terminalId, String pinSaisi) async {
  // TODO 2 : Si tentativesEchouees >= 3, bloquer immédiatement et journaliser 'VERROUILLE_BRUTE_FORCE'
  // Lire AdminConfig (salt, pin_hash), comparer calculerEmpreintePin(salt, pinSaisi) == pin_hash
  // TODO 3 : Journaliser le résultat ('AUTORISE' ou 'REFUSE') dans public."AuditAccesAdmin"
  return false;
}

void main() async {
  await tenterAccesAdmin('TECNO_CAMP_YABASSI_01', '0000'); // Essai 1 (faux)
  await tenterAccesAdmin('TECNO_CAMP_YABASSI_01', '1234'); // Essai 2 (faux)
  await tenterAccesAdmin('TECNO_CAMP_YABASSI_01', '2026'); // Essai 3 (vrai PIN CTO -> succès avant verrou)
}
