import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/api_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input.dart';

class TodoFormView extends StatefulWidget {
  final TodoModel? todo; // Jika null, berarti Tambah. Jika ada, berarti Edit.

  const TodoFormView({Key? key, this.todo}) : super(key: key);

  @override
  State<TodoFormView> createState() => _TodoFormViewState();
}

class _TodoFormViewState extends State<TodoFormView> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  
  bool _isLoading = false;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    // Jika dalam mode Edit, isi form dengan data yang sudah ada
    if (widget.todo != null) {
      _titleController.text = widget.todo!.title;
      _descController.text = widget.todo!.description ?? '';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveTodo() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final title = _titleController.text;
      final description = _descController.text.isEmpty ? null : _descController.text;

      // Panggil API berdasarkan mode (Edit / Tambah)
      final response = widget.todo == null 
        ? await _apiService.createTodo(title, description)
        : await _apiService.updateTodo(widget.todo!.id, {'title': title, 'description': description});

      setState(() => _isLoading = false);

      if (!mounted) return;

      // Evaluasi response berdasarkan parameter `success` dari backend
      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message), backgroundColor: Colors.green),
        );
        Navigator.pop(context, true); // Kembali dan beri sinyal sukses
      } else {
        // Tampilkan pesan error spesifik dari backend (contoh: "Title tidak boleh kosong")
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todo != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit To-Do' : 'Tambah To-Do'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomInput(
                label: 'Judul Tugas (Wajib)',
                controller: _titleController,
                validator: (value) {
                  // Validasi Frontend (sebelum dilempar ke backend)
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas harus diisi';
                  }
                  return null;
                },
              ),
              CustomInput(
                label: 'Deskripsi (Opsional)',
                controller: _descController,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: isEdit ? 'SIMPAN PERUBAHAN' : 'SIMPAN',
                isLoading: _isLoading,
                onPressed: _saveTodo,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
