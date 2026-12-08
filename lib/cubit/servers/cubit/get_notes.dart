import 'dart:convert';

import 'package:app/cubit/servers/cubit/cubit_state.dart';
import 'package:app/model/TaskModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

mixin GetNotes on Cubit<NotesState> {
  Future<void> getNotes() async {
    try {
      final res = await http.get(Uri.parse('https://dummyjson.com/todos'));

      final data = jsonDecode(res.body);

      final notes = (data['todos'] as List)
          .map((e) => TaskModel.fromJson(e))
          .toList();

      emit(NotesSuccess(notes));
    } catch (e) {
      emit(NotesError('Error'));
    }
  }
}
