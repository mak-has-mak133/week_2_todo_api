import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:normal_task/model/task_model.dart';

class ApiService {
  static const String _url = 'https://dummyjson.com/todos';

  // Fetch first 10 todos from the API
  Future<List<TaskModel>> fetchTodos() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      final List<dynamic> jsonList = json['todos'];

      return jsonList.take(10).map((item) {
        return TaskModel(title: item['todo'], isDone: item['completed']);
      }).toList();
    } else {
      throw Exception('Failed to load todos');
    }
  }
}
