import 'package:drift/drift.dart';
import '../app_database.dart';

class UserDao {
  final AppDatabase db;
  UserDao(this.db);

  // Obtener usuario
  Future<UserTable?> getUser(int id) {
    return (db.select(db.user)..where((u) => u.id.equals(id)))
        .getSingleOrNull();
  }

  // Insertar usuario
  Future<int> insertUser({
    required String name,
    double? ratio,          
    double? sensibility,    
    String? photo,
  }) {
    return db.into(db.user).insert(
      UserCompanion.insert(
        name: name,
        ratio: Value(ratio),           
        sensibility: Value(sensibility),
        photo: Value(photo),
      ),
    );
  }

  // Actualizar usuario
  Future<bool> updateUser({
    required int id,
    required String name,
    double? ratio,           
    double? sensibility,     
    String? photo,
  }) {
    return db.update(db.user).replace(
      UserTable(
        id: id,
        name: name,
        ratio: ratio,               
        sensibility: sensibility,
        photo: photo,
      ),
    );
  }

  // Borrar usuario
  Future<int> deleteUser(int id) {
    return (db.delete(db.user)..where((u) => u.id.equals(id))).go();
  }
}
