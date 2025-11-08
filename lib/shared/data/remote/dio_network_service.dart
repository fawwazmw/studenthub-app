import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';

import '../../../configs/app_configs.dart';
import '../../../main/app_env.dart';
import '../../domain/models/either.dart';
import '../../exceptions/http_exception.dart';
import '../local/storage_service.dart';
import '../../globals.dart';
import 'network_service.dart';

class DioNetworkService implements NetworkService {
  final Dio _dio;
  final EnvInfo _env;
  final StorageService _storage;

  DioNetworkService(this._dio, this._env, this._storage) {
    _dio.options = BaseOptions(
      baseUrl: _env.connectionString,
      connectTimeout: AppConfigs.requestTimeout,
      receiveTimeout: AppConfigs.requestTimeout,
    );
    _dio.interceptors.addAll([
      CookieManager(CookieJar()),
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Skip authentication for login/register endpoints
          final skipAuth = RegExp(r"/auth/(login|register|refresh)").hasMatch(options.path);
          if (!skipAuth) {
            // Get token from storage and attach to header
            final token = await _storage.getString(Globals.authTokenKey);
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          handler.next(options);
        }, 
        onError: (e, handler) async {
          // Handle 401 Unauthorized - clear token and force re-login
          if (e.response?.statusCode == 401) {
            // Clear stored token
            try {
              await _storage.remove(Globals.authTokenKey);
            } catch (_) {}
            
            // Note: Navigation to login will be handled by auth state in app
            // The error will bubble up and auth notifier will detect no token
          }
          handler.next(e);
        }
      ),
    ]);
  }

  AppException _mapDioError(Object error) {
    if (error is DioException) {
      final status = error.response?.statusCode;
      
      // Try to extract error message from response body
      String errorMessage = 'Terjadi kesalahan';
      
      if (error.response?.data != null) {
        final data = error.response!.data;
        
        // Backend usually returns {success: false, message: "error message"}
        if (data is Map<String, dynamic>) {
          errorMessage = data['message'] as String? ?? errorMessage;
        } else if (data is String) {
          errorMessage = data;
        }
      }
      
      // Fallback to status code specific messages
      if (error.response?.data == null || errorMessage == 'Terjadi kesalahan') {
        errorMessage = _getStatusCodeMessage(status, error.message);
      }
      
      return HttpException(errorMessage, code: status, cause: error);
    }
    
    return AppException('Terjadi kesalahan koneksi', cause: error);
  }
  
  String _getStatusCodeMessage(int? statusCode, String? originalMessage) {
    switch (statusCode) {
      case 400:
        return 'Data yang dikirim tidak valid';
      case 401:
        return 'Email atau password salah. Silakan coba lagi.';
      case 403:
        return 'Akses ditolak. Anda tidak memiliki izin.';
      case 404:
        return 'Data tidak ditemukan';
      case 409:
        return 'Data sudah ada. Silakan gunakan data lain.';
      case 422:
        return 'Data yang dikirim tidak valid';
      case 500:
        return 'Terjadi kesalahan pada server. Silakan coba lagi.';
      case 502:
      case 503:
      case 504:
        return 'Server sedang tidak tersedia. Silakan coba lagi nanti.';
      default:
        if (statusCode == null) {
          return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
        }
        return originalMessage ?? 'Terjadi kesalahan ($statusCode)';
    }
  }

  @override
  Future<Either<AppException, Response<T>>> get<T>(String path, {Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken}) async {
    try {
      final res = await _dio.get<T>(path, queryParameters: queryParameters, options: options, cancelToken: cancelToken);
      return Right(res);
    } catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<AppException, Response<T>>> post<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken}) async {
    try {
      final res = await _dio.post<T>(path, data: data, queryParameters: queryParameters, options: options, cancelToken: cancelToken);
      return Right(res);
    } catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<AppException, Response<T>>> put<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken}) async {
    try {
      final res = await _dio.put<T>(path, data: data, queryParameters: queryParameters, options: options, cancelToken: cancelToken);
      return Right(res);
    } catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<AppException, Response<T>>> delete<T>(String path, {Object? data, Map<String, dynamic>? queryParameters, Options? options, CancelToken? cancelToken}) async {
    try {
      final res = await _dio.delete<T>(path, data: data, queryParameters: queryParameters, options: options, cancelToken: cancelToken);
      return Right(res);
    } catch (e) {
      return Left(_mapDioError(e));
    }
  }
}

