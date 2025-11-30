
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hello_visual_world/src/model/post.dart';
import 'package:hello_visual_world/src/widget/dependencies.dart';
import 'package:meta/meta.dart';

/// {@template todo_scren}
/// TodoScren widget.
/// {@endtemplate}
class TodoScren extends StatefulWidget {
  /// {@macro todo_scren}
  const TodoScren({
    super.key, // ignore: unused_element
  });

  /// The state from the closest instance of this class
  /// that encloses the given context, if any.
  @internal
  static _TodoScrenState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<_TodoScrenState>();

  @override
  State<TodoScren> createState() => _TodoScrenState();
}

/// State for widget TodoScren.
class _TodoScrenState extends State<TodoScren> {
  late final Dio _dio;

  late Future<List<Post>> _futurePosts;
  /* #region Lifecycle */
  @override
  void initState() {
    super.initState();
    _dio = Dependencies.of(context).dio;
    _futurePosts = _loadTodo();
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
    return Scaffold(
      body: Center(
        child: FutureBuilder<List<Post>>(
          future: _futurePosts,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final posts = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _handleRefresh,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text(post.body),
                    );
                  },
                ),
              );
            } else if (snapshot.hasError) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => setState(() {
                      _futurePosts = _loadTodo();
                    }),
                    child: const Text('Retry'),
                  ),
                ],
              );
            } else {
              return const CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _futurePosts = _loadTodo();
    });
    // Await the future to let the RefreshIndicator know when to stop
    await _futurePosts;
  }

  Future<List<Post>> _loadTodo() async {
    final response = await _dio.get('/posts');

    // return Post.fromJson(response.data); Если один объект
    return (response.data as List<dynamic>)
        .map((e) => Post.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
