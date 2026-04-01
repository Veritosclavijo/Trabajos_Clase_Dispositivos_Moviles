import 'package:ejemplo_2_documentacion/data/repositories/note_repository.dart';
import 'package:ejemplo_2_documentacion/dto/note.dart';

class GetNoteUseCase {
  final NoteRepository repository;

  GetNoteUseCase(this.repository);

  // CAMBIO CLAVE: Ya no pedimos un 'id' y ahora devolvemos una lista (List<Note>)
  Future<List<Note>> call() {
    // Llamamos a una nueva función del repositorio que traerá todas las notas
    return repository.getAllNotes(); 
  }
}