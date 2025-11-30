import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hello_visual_world/src/widget/dependencies.dart';

/// {@template user_screen}
/// UserScreen widget.
/// {@endtemplate}
class UserScreen extends StatefulWidget {
  /// {@macro user_screen}
  const UserScreen({
    super.key, // ignore: unused_element
  });

  @override
  State<UserScreen> createState() => _UserScreenState();
}

/// State for widget UserScreen.
class _UserScreenState extends State<UserScreen> {
  late final Dio _dio;
  /* #region Lifecycle */
  @override
  void initState() {
    super.initState();
    _dio = Dependencies.of(context).dio;
    // Initial state initialization
  }

  @override
  void dispose() {
    // Permanent removal of a tree stent
    super.dispose();
  }
  /* #endregion */

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(_dio.options.baseUrl)));
  }
}
