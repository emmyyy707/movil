import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:movilsurtitela/config/env_config.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  late final Dio dio;
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  Future<void> init() async {
    dio = Dio(
      BaseOptions(
        baseUrl: '${EnvConfig.apiBaseUrl}${EnvConfig.apiPrefix}',
        connectTimeout: const Duration(milliseconds: EnvConfig.connectTimeout),
        receiveTimeout: const Duration(milliseconds: EnvConfig.receiveTimeout),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final accessToken = await _secureStorage.read(key: 'access_token');
        if (accessToken != null && accessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          final refreshed = await _tryRefreshToken();
          if (refreshed) {
            return handler.resolve(await _retryRequest(error.requestOptions));
          } else {
            await _secureStorage.delete(key: 'access_token');
            await _secureStorage.delete(key: 'refresh_token');
          }
        }
        return handler.next(error);
      },
    ));
  }

  Future<bool> _tryRefreshToken() async {
    try {
      final refreshToken = await _secureStorage.read(key: 'refresh_token');
      if (refreshToken == null) return false;

      final response = await Dio().post(
        '${EnvConfig.apiBaseUrl}${EnvConfig.apiPrefix}/auth/refresh',
        data: {'refreshToken': refreshToken},
      );

      final envelope = response.data as Map<String, dynamic>;
      if (envelope['success'] == true && envelope['data'] != null) {
        final data = envelope['data'] as Map<String, dynamic>;
        final newAccessToken = data['accessToken'] as String?;
        final newRefreshToken = data['refreshToken'] as String?;

        if (newAccessToken != null) {
          await _secureStorage.write(key: 'access_token', value: newAccessToken);
        }
        if (newRefreshToken != null) {
          await _secureStorage.write(key: 'refresh_token', value: newRefreshToken);
        }
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions requestOptions) async {
    final accessToken = await _secureStorage.read(key: 'access_token');
    final options = Options(
      method: requestOptions.method,
      headers: {
        ...requestOptions.headers,
        if (accessToken != null) 'Authorization': 'Bearer $accessToken',
      },
    );
    return dio.request(requestOptions.path,
        data: requestOptions.data, queryParameters: requestOptions.queryParameters, options: options);
  }

  Future<Map<String, dynamic>> get(String path, {Map<String, dynamic>? queryParameters}) async {
    final response = await dio.get(path, queryParameters: queryParameters);
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> post(String path, dynamic data) async {
    final response = await dio.post(path, data: data);
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> patch(String path, dynamic data) async {
    final response = await dio.patch(path, data: data);
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> delete(String path) async {
    final response = await dio.delete(path);
    return _handleResponse(response);
  }

  Future<List<dynamic>> getList(String path, {Map<String, dynamic>? queryParameters}) async {
    final response = await dio.get(path, queryParameters: queryParameters);
    return _handleListResponse(response);
  }

  Map<String, dynamic> _handleResponse(Response response) {
    final envelope = response.data as Map<String, dynamic>;
    if (envelope['success'] == true) {
      return envelope['data'] as Map<String, dynamic>;
    } else {
      final message = envelope['message'] ?? envelope['error'] ?? 'Error desconocido';
      throw ApiException(
        message: message,
        code: envelope['error'] ?? 'unknown_error',
        statusCode: response.statusCode,
      );
    }
  }

  List<dynamic> _handleListResponse(Response response) {
    final envelope = response.data as Map<String, dynamic>;
    if (envelope['success'] == true) {
      final data = envelope['data'];
      if (data is List) return data;
      if (data is Map && data.containsKey('items')) return data['items'] as List<dynamic>;
      return [];
    } else {
      final message = envelope['message'] ?? envelope['error'] ?? 'Error desconocido';
      throw ApiException(
        message: message,
        code: envelope['error'] ?? 'unknown_error',
        statusCode: response.statusCode,
      );
    }
  }

  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await _secureStorage.write(key: 'access_token', value: accessToken);
    await _secureStorage.write(key: 'refresh_token', value: refreshToken);
  }

  Future<void> clearTokens() async {
    await _secureStorage.delete(key: 'access_token');
    await _secureStorage.delete(key: 'refresh_token');
  }

  Future<String?> get accessToken async {
    return await _secureStorage.read(key: 'access_token');
  }

  Future<String?> get refreshToken async {
    return await _secureStorage.read(key: 'refresh_token');
  }
}

class ApiException implements Exception {
  final String message;
  final String code;
  final int? statusCode;

  ApiException({required this.message, required this.code, this.statusCode});

  @override
  String toString() => message;
}
