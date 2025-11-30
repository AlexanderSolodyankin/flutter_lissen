import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hello_visual_world/src/core/network/token_interceptor.dart';
import 'package:hello_visual_world/src/widget/dependencies.dart';
import 'package:hello_visual_world/src/widget/todo/todo_scren.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();
  runApp(
    DependenciesScope(
      dependencies: Dependencies(
        preferences: preferences,
        dio: Dio(BaseOptions(baseUrl: "https://jsonplaceholder.typicode.com"))
          ..interceptors.addAll([TokenInterceptor(preferences)]),
      ),
      child: MyApp(),
    ),
  );
}

/// {@template main}
/// MyApp widget.
/// {@endtemplate}
class MyApp extends StatelessWidget {
  /// {@macro main}
  const MyApp({
    super.key, // ignore: unused_element
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TodoScren(),
      builder: (context, child) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.noScaling),
            child: child ?? SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
