import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:app/model/TaskModel.dart';
import 'package:app/cubit/servers/cubit/cubit_state.dart';

mixin GetNotes on Cubit<NotesState> {
  Future<void> getNotes() async {
    emit(NotesLoading());
    try {
      final response = await http.get(Uri.parse('https://dummyjson.com/todos'));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Failed to load todos');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final notes = (data['todos'] as List)
          .map((item) => TaskModel.fromJson(item as Map<String, dynamic>))
          .toList();
      emit(NotesSuccess(notes));
    } catch (_) {
      emit(NotesError('حدث خطأ أثناء تحميل المهام'));
    }
  }
}
