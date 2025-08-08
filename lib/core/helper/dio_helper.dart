import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class DioFactory {
  DioFactory._();

  static Dio? _dio;

  static Future<Dio> getDio() async {
    const timeout = Duration(seconds: 30);

    if (_dio == null) {
      _dio = Dio();

      _dio!
        ..options.connectTimeout = timeout
        ..options.receiveTimeout = timeout
        ..options.followRedirects = true
        ..options.maxRedirects = 5;

      final adapter = IOHttpClientAdapter();
      adapter.onHttpClientCreate = (client) {
        client.idleTimeout = const Duration(seconds: 15);
        client.maxConnectionsPerHost = 5;
        client.autoUncompress = true;
        client.badCertificateCallback = (cert, host, port) => true;
        return client;
      };

      _dio!.httpClientAdapter = adapter;

      await _setHeaders();  // هيدرز محدثة

      _addInterceptors();
    } else {
      // لو الديو موجود بالفعل، حدث الهيدرز (مفيد لو تغير التوكن أو اللغة)
      await _setHeaders();
    }

    return _dio!;
  }

  static Future<void> _setHeaders() async {
    SecureStorage secureStorage=SecureStorageImpl();
    final token=secureStorage.readSecureData('user accessToken');
    _dio?.options.headers = {
      HttpHeaders.authorizationHeader: 'Bearer $token',
      HttpHeaders.acceptHeader: '*/*',
      HttpHeaders.connectionHeader: 'keep-alive',
      'Accept-Encoding': 'gzip, deflate',
      HttpHeaders.contentLanguageHeader: AppConstants.languageId ,
      'Content-Language':AppConstants.languageId,
      'X-Platform': Platform.isAndroid ? 'android' : (Platform.isIOS ? 'ios' : 'web'),
      HttpHeaders.userAgentHeader: 'Dio/Flutter Client',
    };
  }

  static void _addInterceptors() {
    _dio?.interceptors.clear();
    _dio?.interceptors.add(PrettyDioLogger(
      requestBody: true,
      requestHeader: true,
      responseHeader: true,
    ));
    _dio?.interceptors.add(_redirectInterceptor());
  }

  static InterceptorsWrapper _redirectInterceptor() {
    return InterceptorsWrapper(
      onResponse: (response, handler) {
        handler.next(response);
      },
      onError: (DioException error, ErrorInterceptorHandler handler) async {
        if ([301, 302, 307, 308].contains(error.response?.statusCode)) {
          final location = error.response?.headers.value('location');
          if (location != null) {
            try {
              dynamic requestData = error.requestOptions.data;
              if (requestData is FormData) {
                final newFormData = FormData();
                for (final field in requestData.fields) {
                  newFormData.fields.add(MapEntry(field.key, field.value));
                }
                for (final file in requestData.files) {
                  newFormData.files.add(file);
                }
                requestData = newFormData;
              }

              final redirectResponse = await _dio!.request(
                location,
                options: Options(
                  method: error.requestOptions.method,
                  headers: error.requestOptions.headers,
                  followRedirects: true,
                  maxRedirects: 5,
                ),
                data: requestData,
                queryParameters: error.requestOptions.queryParameters,
              );
              handler.resolve(redirectResponse);
              return;
            } catch (_) {}
          }
        }
        handler.next(error);
      },
    );
  }
}
