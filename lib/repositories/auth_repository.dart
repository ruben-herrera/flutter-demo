import 'package:app_demo/models/auth.dart';
import 'package:app_demo/services/demo_service.dart';
import 'package:dio/dio.dart';

class AuthRepository {
  final DemoService _apiService = DemoService();

  Future<AuthData> login(AuthRequest request) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: request.toJson(),
      );
      if (response.statusCode == 200) {
        return AuthData.fromJson(response.data);
      } else {
        throw Exception('Error en la autenticación');
      }
    } catch (e) {
      if (e is DioException) {
        print('**************** ES DIO ERROR ***********');
      }
      throw Exception('Error Auth service $e');
    }
  }

  Future<void> setAuthToken(String token) async {
    try {
      await _apiService.setAuthToken(token);
      print('**** SE GUARDA EL TOKEN ****');
    } catch (e) {
      throw Exception(e);
    }
  }
}
