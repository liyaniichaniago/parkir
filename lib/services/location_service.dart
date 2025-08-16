import 'dart:convert';
import 'package:parkir/const.dart';
import 'package:dio/dio.dart';
import 'package:parkir/model/location_model.dart';

class LocationService {
  final dio = Dio();

  Future<List<LocationModel>> getLocation() async {
    try {
      final response = await dio.get("${baseUrl}location");

      final data = locationModelFromJson(jsonEncode(response.data["data"]));
      print(data.first.name);
      return data;
    } catch (e) {
      print(e);
      return [];
    }
  }
}
