import '../app_database.dart';

class FoodCartDao {
  final AppDatabase db;

  FoodCartDao(this.db);

  // Obtener todos los items del carrito
  Future<List<FoodCartTable>> getAll() {
    return db.select(db.foodCart).get();
  }

  // Insertar alimento en carrito
  Future<int> insert({
    required String name,
    required double carbohydrates,
    required double amount,
    required String measurement,
    required double proteins,
    required double calories,
    required double fat,
  }) {
    return db.into(db.foodCart).insert(
          FoodCartCompanion.insert(
            name: name,
            carbohydrates: carbohydrates,
            amount: amount,
            measurement: measurement,
            proteins: proteins,
            calories: calories,
            fat: fat,
          ),
        );
  }

  // Eliminar del carrito por id
  Future<int> delete(int id) {
    return (db.delete(db.foodCart)
          ..where((tbl) => tbl.id.equals(id)))
        .go();
  }

  // Vaciar carrito completo
  Future<int> clear() {
    return db.delete(db.foodCart).go();
  }
}
