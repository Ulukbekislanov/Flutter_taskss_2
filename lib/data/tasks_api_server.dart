import 'package:dio/dio.dart';
import 'package:flutter_application_19/data/models/tasks_model.dart';

class TasksApiServer {
  final Dio _dio = Dio();


  Future<List<TasksModel>> getTasks() async {
    final response = await _dio.get('https://dummyjson.com/todos');

    final List data = response.data['todos'];

    return data.map((e) => TasksModel.fromJson(e)).toList();
  }

  Future<TasksModel> getTaskById(int id) async {
    final response = await _dio.get(
      'https://dummyjson.com/todos/$id',
    );

    return TasksModel.fromJson(response.data);
  }
}