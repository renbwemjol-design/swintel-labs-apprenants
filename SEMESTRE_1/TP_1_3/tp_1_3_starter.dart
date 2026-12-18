import 'dart:convert';
import 'dart:io';
import 'dart:math';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';
final File sessionLocale = File('session_locale.json');

Future<String> genererEtEnvoyerOtp(String telephone) async {
  // TODO 1 : Générer un code à 6 chiffres avec Random.secure()
  // et l'insérer dans public."OtpSessions" avec expire_le = now + 5 minutes
  return '000000';
}

Future<bool> verifierOtpEtOuvrirSession(String telephone, String codeSaisi) async {
  // TODO 2 : Vérifier en base (telephone, code_otp == codeSaisi, verifie == false, expire_le > now)
  // TODO 3 : Si valide, passer verifie = true en base et écrire sessionLocale (session_locale.json)
  return false;
}

void main() async {
  const String telGerant = '699112233';
  final String codeRecu = await genererEtEnvoyerOtp(telGerant);
  await verifierOtpEtOuvrirSession(telGerant, '999999'); // Test rejet faux code
  await verifierOtpEtOuvrirSession(telGerant, codeRecu); // Test validation vrai code
}
