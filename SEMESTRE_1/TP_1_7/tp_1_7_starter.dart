import 'dart:convert';
import 'dart:io';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

double calculerHauteurRequiseCarte(double textScale) {
  // TODO 1 : Plafonner textScale à 1.6 (clamp(1.0, 1.6)), puis retourner 90.0 + (scaleBorne - 1.0) * 45.0
  return 90.0;
}

Map<String, dynamic> evaluerLayoutAdaptatif(double largeurDp, double hauteurDp, double hauteurCarte) {
  // TODO 2 : Retourner {'mode_rendu': ..., 'overflow_detecte': ...}
  // Règles : largeurDp > 600 -> 'ROW_GRILLE' | 3 * hauteurCarte + 32 > hauteurDp -> 'SCROLL_ACTIF' | sinon -> 'FIT_PLEIN_ECRAN'
  return {'mode_rendu': 'NON_DEFINI', 'overflow_detecte': true};
}

Future<void> auditerFlotteSwintel() async {
  // TODO 3 : Lire GET /rest/v1/ProfilsTerminauxFlotte?select=* et insérer POST /rest/v1/AuditRenduEcran
  print('Audit non implémenté.');
}

void main() async {
  await auditerFlotteSwintel();
}
