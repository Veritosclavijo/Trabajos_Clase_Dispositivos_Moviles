import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ejemplo_2_documentacion/data/repositories/note_repository.dart';
import 'package:ejemplo_2_documentacion/domain/usecases/get_note_usecase.dart';
import 'package:ejemplo_2_documentacion/presentation/pages/home_page.dart';

void main() {
  final dio = Dio();
  final repository = NoteRepository(dio);
  final getNoteUseCase = GetNoteUseCase(repository);

  runApp(MyApp(getNoteUseCase: getNoteUseCase));
}

class MyApp extends StatelessWidget {
  final GetNoteUseCase getNoteUseCase;

  const MyApp({super.key, required this.getNoteUseCase});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: HomePage(getNoteUseCase: getNoteUseCase),
    );
  }
}
