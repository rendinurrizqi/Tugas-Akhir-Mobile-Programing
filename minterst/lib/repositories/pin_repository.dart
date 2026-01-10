import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/pin_model.dart';

class PinRepository {
  final String _baseUrl = "https://api.pexels.com/v1"; // Base URL disesuaikan
  final String _apiKey = dotenv.env['API_KEY'] ?? '';

  // 1. Fungsi untuk mengambil data home (Curated)
Future<List<PinModel>> fetchPins({int page = 1, int perPage = 15}) async {
  // Sekarang URL menggunakan variabel perPage, bukan angka mati 15
  final url = Uri.parse('$_baseUrl/curated?per_page=$perPage&page=$page');
  return await _getData(url);
}

  // 2. Fungsi untuk pencarian (Search) <-- INI YANG HILANG TADI
  Future<List<PinModel>> searchPins(String query) async {
    final url = Uri.parse('$_baseUrl/search?query=$query&per_page=15');
    return await _getData(url);
  }

  // Helper function agar tidak menulis ulang kode http request
  Future<List<PinModel>> _getData(Uri url) async {
    try {
      final response = await http.get(
        url,
        headers: {'Authorization': _apiKey},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> photos = data['photos'];
        return photos.map((json) => PinModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}