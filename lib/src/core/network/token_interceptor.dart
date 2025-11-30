import 'package:dio/dio.dart';
import 'package:hello_visual_world/src/core/constant/prefs_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class TokenInterceptor extends Interceptor {
  TokenInterceptor(this._preferences);

  final SharedPreferences _preferences;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _preferences.getString(authToken);
    if (token != null && token.isNotEmpty) {
      // не перезаписываем, если уже есть
      options.headers.putIfAbsent('Authorization', () => 'Bearer $token');
    }
    handler.next(options);
  }
}
