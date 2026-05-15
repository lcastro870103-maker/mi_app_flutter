import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {

  final CollectionReference usuarios =
      FirebaseFirestore.instance.collection('usuarios');

  Future agregarUsuario(String nombre, int edad) async {
    await usuarios.add({
      'nombre': nombre,
      'edad': edad,
      'fecha': DateTime.now(),
    });
  }
}