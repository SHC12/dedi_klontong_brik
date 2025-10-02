import 'package:dio/dio.dart';

class AppInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers.addAll({
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'X-Request-Id': DateTime.now().microsecondsSinceEpoch.toString(),
    });

    options.extra['startedAt'] = DateTime.now();

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startedAt = response.requestOptions.extra['startedAt'] as DateTime?;
    if (startedAt != null) {
      response.extra['elapsedMs'] = DateTime.now().difference(startedAt).inMilliseconds;
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode;
    final path = err.requestOptions.path;
    final baseMsg = err.message ?? 'Network error';

    String friendly = '[$status] $baseMsg';
    if (status == 404) friendly = 'Not found ($path)';
    if (status == 429) friendly = 'Too many requests ($path)';
    if (status != null && status >= 500) friendly = 'Error ($status). Try again';

    err = DioException(requestOptions: err.requestOptions, response: err.response, type: err.type, error: friendly);

    handler.next(err);
  }
}
