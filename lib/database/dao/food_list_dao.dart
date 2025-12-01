import 'package:drift/drift.dart';

import '../app_database.dart';

class FoodListDao {
  final AppDatabase db;
  FoodListDao(this.db);

  // Obtener todos los alimentos
  Future<List<FoodListTable>> getAll() {
    return db.select(db.foodList).get();
  }

  // Insertar alimento
  Future<int> insert({
    required String name,
    required double amount,
    required String measurement,
    required double equalsCarb,
    required double equalsProt,
    required double equalsCalo,
    required double equalsFat,
    required String type,
    double? oneCup, 
    double? oneUnit,
    double? onePack,
  }) {
    return db
        .into(db.foodList)
        .insert(
          FoodListCompanion.insert(
            name: name,
            amount: amount,
            measurement: measurement,
            equalsToThisCarb: equalsCarb,
            equalsToThisProt: equalsProt,
            equalsToThisCalo: equalsCalo,
            equalsToThisFat: equalsFat,
            typeOfFood: type,
            oneCup: Value(oneCup), 
            oneUnit: Value(oneUnit),
            onePack: Value(onePack),
          ),
        );
  }

  // Actualizar alimento (no cambia el name, que es la PK)
  Future<int> update({
    required String name,
    required double amount,
    required String measurement,
    required double equalsCarb,
    required double equalsProt,
    required double equalsCalo,
    required double equalsFat,
    required String type,
    double? oneCup,
    double? oneUnit,
    double? onePack,
  }) {
    return (db.update(
      db.foodList,
    )..where((tbl) => tbl.name.equals(name))).write(
      FoodListCompanion(
        amount: Value(amount),
        measurement: Value(measurement),
        equalsToThisCarb: Value(equalsCarb),
        equalsToThisProt: Value(equalsProt),
        equalsToThisCalo: Value(equalsCalo),
        equalsToThisFat: Value(equalsFat),
        typeOfFood: Value(type),
        oneCup: Value(oneCup),
        oneUnit: Value(oneUnit),
        onePack: Value(onePack),
      ),
    );
  }

  // Buscar por nombre
  Future<FoodListTable?> getByName(String name) {
    return (db.select(
      db.foodList,
    )..where((tbl) => tbl.name.equals(name))).getSingleOrNull();
  }

  // Eliminar alimento
  Future<int> delete(String name) {
    return (db.delete(db.foodList)..where((tbl) => tbl.name.equals(name))).go();
  }

  // Buscar alimentos que contengan el texto ingresado
  Future<List<FoodListTable>> searchByNameContains(String text) {
    return (db.select(
      db.foodList,
    )..where((tbl) => tbl.name.like('%$text%'))).get();
  }
}
