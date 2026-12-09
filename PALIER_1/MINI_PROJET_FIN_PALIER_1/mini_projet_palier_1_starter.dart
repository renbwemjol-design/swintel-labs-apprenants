import 'dart:convert';
import 'dart:io';
import 'dart:math';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

double calculerDistanceKm(double lat1, double lng1, double lat2, double lng2) {
  // TODO 1 : Formule sphérique de Haversine (R = 6371.0 km)
  return 0.0;
}

Future<void> executerPipelineTourDeControle() async {
  // TODO 2 : Créer une alerte (Amortisseur Toyota par 237699112233), filtrer les magasins certifiés <= 5 km,
  // verrouiller statut_alerte = 'reponse_Orny Auto Yabassi (G2)', créditer +10 pts dans BonusCourtage et afficher le lien wa.me
  print('Pipeline Mini-Projet Palier 1 non implémenté.');
}

void main() async { await executerPipelineTourDeControle(); }
