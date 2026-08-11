import 'package:flutter/material.dart';
import '../models/api_response.dart';
import '../models/todo_model.dart';
import '../services/api_service.dart';
import 'todo_form_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ApiService _apiService = ApiService();
  late Future<ApiResponse<List<TodoModel>>> _todosFuture;

  @override
  void initState() {
    super.initState();
    _refreshTodos();
  }

  // Fungsi untuk memuat ulang data
  void _refreshTodos() {
    setState(() {
      _todosFuture = _apiService.getTodos();
    });
  }

  // Fungsi untuk toggle status To-Do (Complete/Uncomplete)
  void _toggleTodoStatus(TodoModel todo) async {
    // Tampilkan loading overlay atau biarkan berjalan di background
    final response = await _apiService.updateTodo(todo.id, {
      'is_completed': !todo.isCompleted
    });

    if (response.success) {
      _refreshTodos(); // Muat ulang daftar setelah berhasil
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message), backgroundColor: Colors.red),
        );
      }
    }
  }

  // Fungsi untuk menghapus To-Do
  void _deleteTodo(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus To-Do?'),
        content: const Text('Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final response = await _apiService.deleteTodo(id);
      if (response.success) {
        _refreshTodos();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message)),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: FutureBuilder<ApiResponse<List<TodoModel>>>(
        future: _todosFuture,
        builder: (context, snapshot) {
          // STATE 1: LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Pastikan kita memiliki data
          if (!snapshot.hasData) {
            return const Center(child: Text('Terjadi kesalahan yang tidak diketahui.'));
          }

          final response = snapshot.data!;

          // STATE 2: ERROR DARI API (success == false)
          if (!response.success) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  Text(response.message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _refreshTodos,
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          // STATE 3: SUCCESS TAPI KOSONG
          final todos = response.data ?? [];
          if (todos.isEmpty) {
            return const Center(child: Text('Belum ada tugas. Tekan + untuk menambah.'));
          }

          // STATE 4: SUCCESS DENGAN DATA
          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (value) => _toggleTodoStatus(todo),
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
                      color: todo.isCompleted ? Colors.grey : Colors.black,
                    ),
                  ),
                  subtitle: todo.description != null && todo.description!.isNotEmpty
                      ? Text(
                          todo.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                      : null,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          // Navigasi ke Form untuk Edit
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TodoFormView(todo: todo),
                            ),
                          );
                          // Jika user menyimpan, muat ulang daftar
                          if (result == true) {
                            _refreshTodos();
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteTodo(todo.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          // Navigasi ke Form untuk Tambah Baru
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TodoFormView(),
            ),
          );
          // Jika user menambahkan, muat ulang daftar
          if (result == true) {
            _refreshTodos();
          }
        },
      ),
    );
  }
}
