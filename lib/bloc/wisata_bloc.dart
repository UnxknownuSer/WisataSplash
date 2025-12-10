import 'dart:convert';

import 'package:wisatpong/helpers/api.dart';
import 'package:wisatpong/helpers/api_url.dart';
import 'package:wisatpong/model/wisata.dart';
import 'dart:developer' as developer;

class WisataBloc {
  static Future<List<Wisata>> getWisata() async {
    String apiUrl = ApiUrl.listWisata;
    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);
    List<dynamic> listWisata =
        jsonObj is List ? jsonObj : (jsonObj as Map<String, dynamic>)['data'];
    List<Wisata> wisata = [];
    for (int i = 0; i < listWisata.length; i++) {
      wisata.add(Wisata.fromJson(listWisata[i]));
    }
    return wisata;
  }

  static Future<bool> addWisata({Wisata? wisata}) async {
    String apiUrl = ApiUrl.createWisata;

    var body = {
      "kode_wisata": wisata!.kodeWisata,
      "nama_wisata": wisata.namaWisata,
      "lokasi": wisata.lokasi,
      "deskripsi": wisata.deskripsi,
      "harga_tiket": wisata.hargaTiket.toString(),
    };

    try {
      var response = await Api().post(apiUrl, body);
      print('addWisata: $response');
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          if (jsonObj is Map && (jsonObj['status'] == true || jsonObj['data'] != null)) {
            return true;
          }
        } catch (e) {
          print('addWisata: JSON decode error: $e');
        }
      }
      return false;
    } catch (e) {
      print('addWisata error: $e');
      return false;
    }
  }

  static Future<bool> updateWisata({required Wisata wisata}) async {
    String apiUrl = ApiUrl.updateWisata(wisata.id!);

    var body = {
      "kode_wisata": wisata.kodeWisata,
      "nama_wisata": wisata.namaWisata,
      "lokasi": wisata.lokasi,
      "deskripsi": wisata.deskripsi,
      "harga_tiket": wisata.hargaTiket.toString(),
    };
    print("Body : $body");

    try {
      var response = await Api().put(apiUrl, body);
      print('Update response: $response');
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 204) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          return jsonObj['data'] == true || jsonObj['status'] == true;
        } catch (e) {
          print('Update error: $e');
        }
      }
      return false;
    } catch (e) {
      print('Update error: $e');
      return false;
    }
  }

  static Future<bool> deleteWisata({int? id}) async {
    String apiUrl = ApiUrl.deleteWisata(id!);

    try {
      var response = await Api().delete(apiUrl);
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 204) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          return jsonObj['data'] == true || jsonObj['status'] == true;
        } catch (e) {
          print('deleteWisata: JSON decode error: $e');
        }
      }
      return false;
    } catch (e) {
      print('deleteWisata error: $e');
      return false;
    }
  }
}
