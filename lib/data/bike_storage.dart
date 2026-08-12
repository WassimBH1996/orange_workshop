import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:orange_workshop/models/bike_model.dart';
import 'package:orange_workshop/data/bike_data.dart';

class BikeStorage {
  static const String _key = 'bikes_list';

  static Future<List<BikeModel>> loadBikes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString(_key);

    if (savedData == null) {
      await saveBikes(bikesFakeData);
      return bikesFakeData;
    }

    final List decoded = jsonDecode(savedData);
    return decoded.map((item) => BikeModel.fromJson(item)).toList();
  }

  static Future<void> saveBikes(List<BikeModel> bikes) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      bikes.map((bike) => bike.toJson()).toList(),
    );
    await prefs.setString(_key, encoded);
  }
}
