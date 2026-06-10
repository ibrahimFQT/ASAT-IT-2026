import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/car_model.dart';

class ApiService {
  Future<List<CarModel>> getCars() async {
    final response = await http.get(
      Uri.parse("https://myfakeapi.com/api/cars/"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['cars'];

      return list.map((e) => CarModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}