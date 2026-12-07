import 'dart:async';
import 'dart:convert';
import 'dart:io';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';

Future<Map<String, double>> interrogerCapteurBrut(double lat, double lng, int latenceMs) async {
  // TODO 1 : Simuler l'attente via Future.delayed(Duration(milliseconds: latenceMs)) et retourner {'lat': lat, 'lng': lng}
  return {'lat': 0.0, 'lng': 0.0};
}

Future<Map<String, dynamic>> acquerirPositionSecurisee(double lat, double lng, int latenceMs) async {
  // TODO 2 : Encapsuler interrogerCapteurBrut avec .timeout(const Duration(seconds: 3))
  // Si TimeoutException -> retourner {'lat': 4.0510, 'lng': 9.7679, 'mode': 'REPLI_CAMP_YABASSI'}
  return {'lat': 0.0, 'lng': 0.0, 'mode': 'NON_IMPLEMENTE'};
}

Future<void> executerCampagneGps() async {
  // TODO 3 : Lire GET /rest/v1/SondesGpsTerrain?select=* et insérer dans AuditAcquisitionGps
  print('Campagne GPS non implémentée.');
}

void main() async { await executerCampagneGps(); }
