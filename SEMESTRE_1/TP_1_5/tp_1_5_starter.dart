import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

final String rawUrl = Platform.environment['SUPABASE_URL'] ?? 'VOTRE_SUPABASE_URL';
final String supabaseUrl = rawUrl.replaceAll(RegExp(r'/rest/v1/?$'), '');
final String supabaseAnonKey = Platform.environment['SUPABASE_ANON_KEY'] ?? 'VOTRE_SUPABASE_ANON_KEY';
final Map<String, int> bucketStorageSimule = {};

Uint8List reduireFluxSiLourd(Uint8List fluxBrut) {
  // TODO 1 : Si fluxBrut.lengthInBytes > 2 * 1024 * 1024, réduire sous 200 Ko (< 204800 octets)
  return fluxBrut;
}

Future<void> ingererComptoirHybride(String nom, String tel, Uint8List photoBrute) async {
  // TODO 2 : Compresser via reduireFluxSiLourd(), stocker dans bucketStorageSimule avec clé horodatée,
  // puis insérer dans $supabaseUrl/rest/v1/Magasins
  // TODO 3 : Si HTTP != 201 (ex: 409 doublon), supprimer la clé dans bucketStorageSimule (rollback)
}

void main() async {
  final Uint8List photoLourde = Uint8List(3600000); // 3.6 Mo (> 2 Mo)
  await ingererComptoirHybride('Auto Pieces Akwa', '677889900', photoLourde); // Succès attendu
  await ingererComptoirHybride('Doublon Kamga', '699112233', photoLourde);    // Conflit 409 -> Rollback Storage
}
