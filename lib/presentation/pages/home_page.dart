import 'package:flutter/material.dart';
import 'package:ejemplo_2_documentacion/dto/note.dart';
import 'package:ejemplo_2_documentacion/domain/usecases/get_note_usecase.dart';

class HomePage extends StatefulWidget {
  final GetNoteUseCase getNoteUseCase;

  const HomePage({super.key, required this.getNoteUseCase});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Note>> _notesFuture;
  
  // 1. AÑADIDO: El controlador para leer el texto que se escriba en el cuadro
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAllNotes();
  }

  // BUENA PRÁCTICA: Siempre debemos destruir el controlador al salir de la pantalla
  // para que la aplicación no consuma memoria de más.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _loadAllNotes() {
    setState(() {
      _notesFuture = widget.getNoteUseCase(); 
    });
  }

  // 2. AÑADIDO: La función que enviaste para mostrar el cuadro de diálogo
  Future<void> _displayDialog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Input'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(hintText: "Escribe una nueva tarea..."),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                // Aquí cerramos el cuadro de diálogo al presionar OK
                Navigator.pop(context);
                
                // Podemos ver en consola lo que el usuario escribió:
                debugPrint("El usuario escribió: ${_controller.text}");
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF0F4), 
      appBar: AppBar(
        backgroundColor: const Color(0xFFD4BEE4),
        title: const Text(
          'Tareas (JSONPlaceholder)',
          style: TextStyle(color: Colors.black87),
        ),
        // 3. AÑADIDO: Un botón en la esquina superior derecha para abrir el diálogo
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black87),
            tooltip: 'Añadir tarea',
            onPressed: () => _displayDialog(context),
          ),
        ],
      ),
      
      body: FutureBuilder<List<Note>>(
        future: _notesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error al cargar: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            
            final listaNotas = snapshot.data!;
            
            return ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: listaNotas.length,
              itemBuilder: (context, index) {
                final note = listaNotas[index];
                final bool estaCompletada = note.completed;

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  color: Colors.white,
                  child: ListTile(
                    leading: Icon(
                      estaCompletada ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: estaCompletada ? Colors.green : Colors.grey.shade500,
                    ),
                    title: Text(
                      note.title,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text('ID: ${note.id} · Usuario: ${note.userId}'),
                    trailing: Text(
                      estaCompletada ? 'Completada' : 'Pendiente',
                      style: TextStyle(
                        color: estaCompletada ? Colors.green : Colors.grey.shade500,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No hay datos disponibles'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE6D6F6),
        onPressed: _loadAllNotes,
        child: const Icon(Icons.refresh, color: Colors.black87),
      ),
    );
  }
}