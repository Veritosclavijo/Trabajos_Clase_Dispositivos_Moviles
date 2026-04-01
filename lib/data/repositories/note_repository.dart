import 'package:dio/dio.dart';
import 'package:ejemplo_2_documentacion/dto/note.dart';

class NoteRepository {
  final Dio dio;

  NoteRepository(this.dio);

  // 1. Cambiamos el nombre de la función y ahora devuelve una lista: Future<List<Note>>
  Future<List<Note>> getAllNotes() async {
    // 2. Cambiamos el enlace para traer la lista de tareas (/todos en lugar de /posts)
    final response = await dio.get('https://jsonplaceholder.typicode.com/todos');

    // 3. Convertimos la respuesta (que es una lista de datos en bruto) a una lista de objetos Note
    final List<dynamic> data = response.data;
    
    return data.map((json) => Note.fromJson(json)).toList();
  }
}