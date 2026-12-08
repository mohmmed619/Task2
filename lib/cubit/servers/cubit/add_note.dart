import 'dart:convert';

import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:app/model/TaskModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

mixin AddNote on Cubit<NotesState> {
  Future<void> addNote(String title) async {
    try {
      final res = await http.post(
        Uri.parse('https://dummyjson.com/todos/add'),
        body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
        headers: {'Content-Type': 'application/json'},
      );

      final note = TaskModel.fromJson(jsonDecode(res.body));

      final notes = (state as NotesSuccess).notes;

      emit(NotesSuccess([note, ...notes]));
    } catch (e) {
      emit(NotesError('Error'));
    }
  }
}
