import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/place.dart';

class PlaceService {
  final http.Client _client;

  PlaceService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse(ApiConfig.getAllPlaceUrl);
    final response = await _client.get(uri).timeout(
          const Duration(seconds: 10),
        );

    if (response.statusCode != 200) {
      throw Exception('Failed to load places (HTTP ${response.statusCode})');
    }

    final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
