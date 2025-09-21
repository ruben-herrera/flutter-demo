import 'dart:convert';
import 'package:app_demo/services/token_manager.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DemoService {
  static final DemoService _instance = DemoService._internal();
  late Dio _dio;
  String? _currentToken;

  factory DemoService() {
    return _instance;
  }

  DemoService._internal() {
    // Configuración base de Dio
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com/', // API de ejemplo
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Interceptor para logging
    _dio.interceptors.add(
      PrettyDioLogger(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );

    // Interceptor para manejar tokens de autenticación
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Obtener el token actualizado
          final token = await TokenManager.getToken();

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
            _currentToken = token; // Guardar el token actual en memoria
          }

          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          // Manejo global de errores
          if (e.response?.statusCode == 401) {
            await clearToken();
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<void> setAuthToken(String token) async {
    await TokenManager.saveToken(token);
    _currentToken = token;
  }

  Future<void> clearToken() async {
    await TokenManager.clearToken();
    _currentToken = null;
  }

  // GET Request
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  // POST Request
  Future<Response> post(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  // PUT Request
  Future<Response> put(String endpoint, {dynamic data}) async {
    try {
      final response = await _dio.put(endpoint, data: data);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  // DELETE Request
  Future<Response> delete(String endpoint) async {
    try {
      final response = await _dio.delete(endpoint);
      return response;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  // Manejo de errores de Dio
  void _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      throw Exception('Tiempo de conexión agotado');
    } else if (e.type == DioExceptionType.receiveTimeout) {
      throw Exception('Tiempo de respuesta agotado');
    } else if (e.type == DioExceptionType.badResponse) {
      // Puedes manejar diferentes códigos de estado aquí
      final statusCode = e.response?.statusCode;
      final message = e.response?.data?['message'] ?? 'Error del servidor';
      throw Exception('Error $statusCode: $message');
    } else if (e.type == DioExceptionType.cancel) {
      throw Exception('Petición cancelada');
    } else {
      throw Exception('Error de conexión: ${e.message}');
    }
  }

  String? get currentToken => _currentToken;
}
