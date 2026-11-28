import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

const String supabaseUrl = 'VOTRE_SUPABASE_URL';
const String supabaseAnonKey = 'VOTRE_SUPABASE_ANON_KEY';
final File fichierSoute = File('soute_alertes.json');

Future<void> propulserAlerte({required bool reseauDisponible}) async {
  final Uint8List audioBytes = Uint8List.fromList(utf8.encode('AAC_AUDIO_RANGE_ROVER_2010'));
  // TODO 1 : Encoder audioBytes en Base64 (base64Encode)
  try {
    if (!reseauDisponible) throw const SocketException('Coupure 4G Camp Yabassi');
  } catch (e) {
    print('⚠️ Coupure détectée : $e');
    // TODO 2 : Sauvegarder l'alerte en attente dans fichierSoute (soute_alertes.json)
  }
}

Future<void> synchroniserSouteVersCloud() async {
  // TODO 3 : Lire fichierSoute, envoyer en POST vers Supabase puis vider fichierSoute
}

void main() async {
  await propulserAlerte(reseauDisponible: false);
  await synchroniserSouteVersCloud();
}
