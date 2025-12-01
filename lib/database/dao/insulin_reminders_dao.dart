import 'package:drift/drift.dart';
import '../app_database.dart';

class InsulinRemindersDao {
  final AppDatabase db;
  InsulinRemindersDao(this.db);

  /// Obtener todos los recordatorios, ordenados por hora
  Future<List<InsulinRemindersTable>> getAll() {
    return (db.select(db.insulinReminders)
          ..orderBy([
            (t) => OrderingTerm.asc(t.hour),
            (t) => OrderingTerm.asc(t.minute),
          ]))
        .get();
  }

  /// Insertar un recordatorio
  Future<int> insert({
    required String title,
    required int hour,
    required int minute,
    bool enabled = true,
    required String insulinType,  // nuevo
    double? dose, 
  }) {
    return db.into(db.insulinReminders).insert(
          InsulinRemindersCompanion.insert(
            title: title,
            hour: hour,
            minute: minute,
            insulinType: insulinType,
            enabled: Value(enabled),
            dose: Value(dose),
            
          ),
        );
  }

  /// Cambiar estado (ON/OFF)
  Future<int> updateEnabled({
    required int id,
    required bool enabled,
  }) {
    return (db.update(db.insulinReminders)
          ..where((tbl) => tbl.id.equals(id)))
        .write(InsulinRemindersCompanion(
      enabled: Value(enabled),
    ));
  }

  /// Eliminar recordatorio
  Future<int> delete(int id) {
    return (db.delete(db.insulinReminders)
          ..where((tbl) => tbl.id.equals(id)))
        .go();
  }
}
