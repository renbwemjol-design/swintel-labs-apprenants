import 'dart:convert';
import 'dart:io';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

String? decapageNumeroCameroun(String brut) {
  // TODO 1 : Supprimer \D, retirer '00' en tête, ajouter '237' si 9 chiffres commençant par '6',
  // et valider strictement ^2376\d{8}$ (12 chiffres), sinon retourner null.
  return null;
}

String? genererLienWhatsAppSecurise(String brut, String message) {
  // TODO 2 : Utiliser decapageNumeroCameroun(brut) et Uri.encodeComponent(message)
  return null;
}

Future<void> assainirAnnuaireTerrain() async {
  // TODO 3 : Lire GET /rest/v1/AnnuaireBrutTerrain?select=* et insérer dans AuditNumerosNettoyes
  print('Assainissement non implémenté.');
}

void main() async { await assainirAnnuaireTerrain(); }
