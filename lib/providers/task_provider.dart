import 'package:flutter/material.dart';
import 'package:normal_task/datasource/database_helper.dart';
import 'package:normal_task/model/task_model.dart';
import 'package:normal_task/service/api_service.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> _tasks = [];
  bool _isFetching = false;

  List<TaskModel> get tasks => _tasks;

  bool get isFetching => _isFetching;

  final ApiService _apiService = ApiService();

  Future<void> loadTasks() async {
    _tasks = await DatabaseHelper.instance.getAllTasks();
    notifyListeners();
  }

  // fetch from API and save each task into SQLite, then reload
  Future<void> fetchFromApi() async {
    _isFetching = true;
    notifyListeners();

    try {
      final apiTasks = await _apiService.fetchTodos();

      for (final task in apiTasks) {
        await DatabaseHelper.instance.insertTask(
          task.title,
          isDone: task.isDone,
        );
      }

      await loadTasks(); // reload from SQLite after inserting
    } catch (e) {
      debugPrint('API fetch failed: $e');
    }

    _isFetching = false;
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    await DatabaseHelper.instance.insertTask(title);
    await loadTasks();
  }

  Future<void> toggleTask(int id, bool currentStatus) async {
    await DatabaseHelper.instance.updateTask(id, !currentStatus);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);
    await loadTasks();
  }
  
  Future<void> editTask(int id, String newTitle) async {
    await DatabaseHelper.instance.updateTaskTitle(id, newTitle);
    await loadTasks();
  }
}
