import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// {@template dependencies}
/// Dependencies.
/// {@endtemplate}
final class Dependencies {
  /// {@macro dependencies}
  Dependencies({required this.dio, required this.preferences});

  final Dio dio;

  final SharedPreferences preferences;

  /// The state from the closest instance of this class
  /// that encloses the given context, if any.
  /// e.g. `Dependencies.maybeOf(context)`.
  static Dependencies? maybeOf(BuildContext context, {bool listen = true}) =>
      listen
      ? context
            .dependOnInheritedWidgetOfExactType<DependenciesScope>()
            ?.dependencies
      : context
            .getInheritedWidgetOfExactType<DependenciesScope>()
            ?.dependencies;

  static Never _notFoundInheritedWidgetOfExactType() => throw ArgumentError(
    'Out of scope, not found inherited widget '
        'a Dependencies of the exact type',
    'out_of_scope',
  );

  /// The state from the closest instance of this class
  /// that encloses the given context.
  /// e.g. `Dependencies.of(context)`
  static Dependencies of(BuildContext context, {bool listen = false}) =>
      maybeOf(context, listen: listen) ?? _notFoundInheritedWidgetOfExactType();
}

/// {@template dependencies}
/// DependenciesScope widget.
/// {@endtemplate}
class DependenciesScope extends InheritedWidget {
  /// {@macro dependencies}
  const DependenciesScope({
    required this.dependencies,
    required super.child,
    super.key, // ignore: unused_element
  });

  final Dependencies dependencies;

  @override
  bool updateShouldNotify(DependenciesScope oldWidget) => false;
}
