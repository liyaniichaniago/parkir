import 'dart:convert';

import 'package:parkir/model/location_model.dart';

List<HistoryModel> historyModelFromJson(String str) => List<HistoryModel>.from(
    json.decode(str).map((x) => HistoryModel.fromJson(x)));

String historyModelToJson(List<HistoryModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class HistoryModel {
  int id;
  int userId;
  int locationId;
  int duration;
  String date;
  String vehicleColor;
  String numberPlate;
  DateTime createdAt;
  DateTime updatedAt;
  LocationModel location;

  HistoryModel({
    required this.id,
    required this.userId,
    required this.locationId,
    required this.duration,
    required this.date,
    required this.vehicleColor,
    required this.numberPlate,
    required this.createdAt,
    required this.updatedAt,
    required this.location,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) => HistoryModel(
      id: json["id"],
      userId: json["user_id"],
      locationId: json["location_id"],
      duration: json["duration"],
      date: json["date"],
      vehicleColor: json["vehicle_color"],
      numberPlate: json["number_plate"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
      location: LocationModel.fromJson(json["location"]));

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "location_id": locationId,
        "duration": duration,
        "date": date,
        "vehicle_color": vehicleColor,
        "number_plate": numberPlate,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "location": location.toJson()
      };
}
