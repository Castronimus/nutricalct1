import 'package:drift/drift.dart';
import '../app_database.dart';

class DatesDao {
  final AppDatabase db;
  DatesDao(this.db);

  /// Insertar un registro de ingesta
  Future<int> insert({
    required String day,          // ej: "2025-11-29"
    required String time,         // ej: "22:15"
    required String foods,        // ej: "Arroz (1 taza), Pollo (150 g)"
    required double carbohydrates,
    required double proteins,
    required double calories,
    required double fat,
  }) {
    return db.into(db.dates).insert(
      DatesCompanion.insert(
        day: day,
        time: time,
        foods: foods,
        carbohydrates: carbohydrates,
        proteins: proteins,
        calories: calories,
        fat: fat,
      ),
    );
  }

  /// Obtener TODO el historial, ordenado día/hora descendente
  Future<List<DatesTable>> getAllHistory() {
    return (db.select(db.dates)
          ..orderBy([
            (t) => OrderingTerm.desc(t.day),
            (t) => OrderingTerm.desc(t.time),
          ]))
        .get();
  }

  /// Obtener los últimos N registros (para "ingeridos recientemente")
  Future<List<DatesTable>> getRecent({int limit = 10}) {
    return (db.select(db.dates)
          ..orderBy([
            (t) => OrderingTerm.desc(t.day),
            (t) => OrderingTerm.desc(t.time),
          ])
          ..limit(limit))
        .get();
  }

  /// (Opcional) Borrar todo el historial
  Future<int> clearAll() {
    return db.delete(db.dates).go();
  }
}
