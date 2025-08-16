import 'dart:convert';
import 'package:parkir/const.dart';
import 'package:dio/dio.dart';
import 'package:parkir/model/history_model.dart';
import 'package:parkir/providers/get_token.dart';
import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';

class HistoryService {
  final dio = Dio();

  final BuildContext context;

  HistoryService(this.context);

  Future<List<HistoryModel>> getHistory() async {
    try {
      final userId = Provider.of<TokenProvider>(context, listen: false).userId;
      final response = await dio.get("${baseUrl}history/${userId}");

      final data = historyModelFromJson(jsonEncode(response.data["data"]));
      print(data.first);
      return data;
    } catch (e) {
      print(e);
      return [];
    }
  }

  Future createHistory(
    int userId,
    int locationId,
    int duration,
    String date,
    String vehicleColor,
    String numberPlate,
  ) async {
    try {
      final mapData = {
        "user_id": userId,
        "location_id": locationId,
        "duration": duration,
        "date": date,
        "vehicle_color": vehicleColor,
        "number_plate": numberPlate,
      };
      final response = await dio.post(
        "${baseUrl}history/create",
        data: mapData,
      );

      print(response.data);
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
