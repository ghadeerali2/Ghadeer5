import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../helpera/constants.dart';

class Todo {
  final int id;
  final String title;
  final bool completed;

  Todo({
    required this.id,
    required this.title,
    required this.completed,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      completed: json['completed'] ?? false,
    );
  }
}

class TodoApiService {
  final String _baseUrl = AppConstants.apiBaseUrl;

  Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse('$_baseUrl/todos'));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body)['todos'];
      return data.map((json) => Todo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load todos');
    }
  }
}