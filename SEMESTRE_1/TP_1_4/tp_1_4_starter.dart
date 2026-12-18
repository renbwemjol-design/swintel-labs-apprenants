import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

double calculerDistanceHaversine(double lat1, double lng1, double lat2, double lng2) {
  // TODO 1 : Implémenter la formule de Haversine (rayon Terre = 6371.0 km, deg * pi / 180)
  return 0.0;
}

Future<void> enrollerMagasinAvecTraceur(String nom, String tel, double lat, double lng) async {
  // TODO 2 : Récupérer les hubs actifs sur $supabaseUrl/rest/v1/HubsRegionaux?actif=eq.true
  // et vérifier si la distance au hub le plus proche est <= 25.0 km (sinon lever une Exception)

  // TODO 3 : Si valide, insérer dans $supabaseUrl/rest/v1/Magasins
}

void main() async {
  await enrollerMagasinAvecTraceur('Pieces Bonaberi Express', '677001122', 4.0750, 9.6750); // Valide (< 25 km de Douala)
  await enrollerMagasinAvecTraceur('Boutique Fantome Ocean', '655009988', 0.0, 0.0);        // Rejeté (Null Island)
}
