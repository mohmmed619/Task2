import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/model/TaskModel.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:http/http.dart' as http;

mixin AddNote on Cubit<NotesState> {
  Future<void> addNote(String title) async {
    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/todos/add'),
        body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Failed to add todo');
      }
      final newNote = TaskModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
      final notes = state is NotesSuccess
          ? List<TaskModel>.from((state as NotesSuccess).notes)
          : <TaskModel>[];
      notes.insert(0, newNote);
      emit(NotesSuccess(notes));
    } catch (_) {
      emit(NotesError('فشل إضافة المهمة'));
    }
  }
}
