import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/api_response.dart';
import '../models/todo_model.dart';

/// Service untuk menangani komunikasi dengan backend (Sesi 7).
/// Telah disesuaikan dengan skema Global Response Formatter.

class ApiService {
  final String _baseUrl = '${AppConstants.baseUrl}/api/todos';

  // GET: Mendapatkan daftar semua To-Do
  Future<ApiResponse<List<TodoModel>>> getTodos() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      final jsonBody = jsonDecode(response.body);

      // Gunakan wrapper ApiResponse untuk memparsing data
      return ApiResponse<List<TodoModel>>.fromJson(
        jsonBody,
        (data) {
          // data di sini adalah array (List)
          List<dynamic> list = data as List<dynamic>;
          return list.map((item) => TodoModel.fromJson(item)).toList();
        },
      );
    } catch (e) {
      return ApiResponse(success: false, message: 'Gagal terhubung ke server: $e');
    }
  }

  // POST: Membuat To-Do baru
  Future<ApiResponse<TodoModel>> createTodo(String title, String? description) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'description': description,
        }),
      );
      final jsonBody = jsonDecode(response.body);

      return ApiResponse<TodoModel>.fromJson(
        jsonBody,
        (data) => TodoModel.fromJson(data), // Parse object tunggal
      );
    } catch (e) {
      return ApiResponse(success: false, message: 'Kesalahan jaringan: $e');
    }
  }

  // PUT: Memperbarui To-Do (Partial Update)
  Future<ApiResponse<TodoModel>> updateTodo(int id, Map<String, dynamic> updateData) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(updateData),
      );
      final jsonBody = jsonDecode(response.body);

      return ApiResponse<TodoModel>.fromJson(
        jsonBody,
        (data) => TodoModel.fromJson(data),
      );
    } catch (e) {
      return ApiResponse(success: false, message: 'Kesalahan jaringan: $e');
    }
  }

  // DELETE: Menghapus To-Do
  Future<ApiResponse<void>> deleteTodo(int id) async {
    try {
      final response = await http.delete(Uri.parse('$_baseUrl/$id'));
      final jsonBody = jsonDecode(response.body);

      return ApiResponse<void>.fromJson(
        jsonBody,
        (data) => null, // Tidak perlu parsing data saat delete
      );
    } catch (e) {
      return ApiResponse(success: false, message: 'Kesalahan jaringan: $e');
    }
  }
}
