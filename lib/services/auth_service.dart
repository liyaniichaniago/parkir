import 'package:dio/dio.dart';
import 'package:parkir/const.dart';

class AuthService {
  final dio = Dio();

  Future register(
    String name,
    String email,
    String noHp,
    String password,
  ) async {
    try {
      final mapData = {
        "name": name,
        "email": email,
        "no_hp": noHp,
        "password": password,
      };
      final response = await dio.post(
        "${baseUrl}register",
        data: mapData,
      );
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  Future login(
    String email,
    String password,
  ) async {
    try {
      final mapData = {
        "email": email,
        "password": password,
      };
      final response = await dio.post(
        "${baseUrl}login",
        data: mapData,
      );
      return response;
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
