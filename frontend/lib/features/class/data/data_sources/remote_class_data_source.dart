import 'package:dio/dio.dart';
import 'package:study_link/core/network/api_client.dart';

class RemoteClassDataSource {
  final ApiClient apiClient;

  RemoteClassDataSource({required this.apiClient});

  Future<void> createClass({
    required String name,
    required String description,
    required bool isPrivate,
  }) async {
    await apiClient.post(
      "Class/1",
      data: {"name": name, "description": description, "isPrivate": isPrivate},
      deduplicate: true,
      options: Options(extra: {"noAuth": false}),
    );
  }

  Future<List<dynamic>> getUserClasses() async {
    final response = await apiClient.get(
      "Class/1",
      deduplicate: true,
      options: Options(extra: {"noAuth": false}),
    );
    return response;
  }

  Future<void> joinClass({required String code}) async {
    await apiClient.post(
      "Class/1/join",
      deduplicate: true,
      data: {"code": code},
      options: Options(extra: {"noAuth": false}),
    );
  }

  Future<void> leaveClass({required String id}) async {
    await apiClient.delete(
      "Class/1/leave/$id",
      deduplicate: true,
      options: Options(extra: {"noAuth": false}),
    );
  }

  Future<List<dynamic>> getClassCategories({required String classId}) async {
    final response = await apiClient.get(
      "Class/1/content-categories/$classId",
      deduplicate: true,
      options: Options(extra: {"noAuth": false}),
    );
    return response;
  }

  Future<void> createCategoryContent({
    required String classId,
    required String name,
    required String? description,
  }) async {
    await await apiClient.post(
      "Class/1/content-categories/$classId",
      deduplicate: true,
      data: {"name": name, "description": description},
      options: Options(extra: {"noAuth": false}),
    );
  }

  Future<Map<String,dynamic>> getStudentInfo({required String classId}) async {
    final response = await apiClient.get(
      "Class/1/student/$classId",
      deduplicate: true,
      options: Options(extra: {"noAuth": false}),
    );
    return response;
  }
}
