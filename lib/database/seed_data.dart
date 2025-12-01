import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_list_dao.dart';

/// Inserta alimentos base en la tabla food_list
Future<void> seedFoods() async {
  final db = AppDatabase.instance;
  final dao = FoodListDao(db);

  // Lista de alimentos base
  // amount, oneCup, oneUnit están en GRAMOS
  final List<Map<String, dynamic>> foods = [
    {
      "name": "Arroz",
      "amount": 100.0,
      "carb": 28.0,
      "prot": 2.6,
      "calo": 130.0,
      "fat": 0.3,
      "type": "Cereal",
      "oneCup": 160.0, // 1 taza arroz cocido ~160g
      "oneUnit": null,
    },
    {
      "name": "Fideos",
      "amount": 100.0,
      "carb": 25.0,
      "prot": 5.0,
      "calo": 157.0,
      "fat": 1.0,
      "type": "Cereal",
      "oneCup": 140.0, // 1 taza fideos cocidos ~140g
      "oneUnit": null,
    },

    // PANES
    {
      "name": "Marraqueta",
      "amount": 50.0, // media marraqueta
      "carb": 27.0,
      "prot": 4.5,
      "calo": 140.0,
      "fat": 1.5,
      "type": "Pan",
      "oneCup": null,
      "oneUnit": 100.0, // 1 marraqueta entera
    },
    {
      "name": "Hallulla",
      "amount": 50.0,
      "carb": 25.0,
      "prot": 4.3,
      "calo": 150.0,
      "fat": 3.4,
      "type": "Pan",
      "oneCup": null,
      "oneUnit": 100.0,
    },
    {
      "name": "Pan Amasado",
      "amount": 50.0,
      "carb": 28.0,
      "prot": 4.0,
      "calo": 145.0,
      "fat": 2.5,
      "type": "Pan",
      "oneCup": null,
      "oneUnit": 100.0,
    },
    {
      "name": "Pan con Palta",
      "amount": 70.0, // aprox 1/2 marraqueta + palta
      "carb": 30.0,
      "prot": 5.0,
      "calo": 190.0,
      "fat": 7.0,
      "type": "Pan",
      "oneCup": null,
      "oneUnit": 70.0,
    },

    // DULCES/POSTRES 
    {
      "name": "Manjar",
      "amount": 30.0,
      "carb": 20.0,
      "prot": 2.0,
      "calo": 122.0,
      "fat": 3.0,
      "type": "Dulce",
      "oneCup": 300.0, // 1 taza manjar ~300g
      "oneUnit": 15.0, // 1 cucharadita
    },
    {
      "name": "Panqueques con Manjar",
      "amount": 100.0, // 2 panqueques aprox
      "carb": 45.0,
      "prot": 6.0,
      "calo": 340.0,
      "fat": 12.0,
      "type": "Dulce",
      "oneCup": null,
      "oneUnit": 50.0, // 1 panqueque
    },
    {
      "name": "Calzones Rotos",
      "amount": 40.0,
      "carb": 22.0,
      "prot": 2.0,
      "calo": 150.0,
      "fat": 6.0,
      "type": "Dulce",
      "oneCup": null,
      "oneUnit": 40.0,
    },
    {
      "name": "Churros",
      "amount": 60.0, // 3 churros pequeños
      "carb": 26.0,
      "prot": 2.0,
      "calo": 200.0,
      "fat": 10.0,
      "type": "Dulce",
      "oneCup": null,
      "oneUnit": 20.0, // 1 churro pequeño
    },
    {
      "name": "Donut",
      "amount": 75.0, // donut estándar
      "carb": 30.0,
      "prot": 4.0,
      "calo": 260.0,
      "fat": 14.0,
      "type": "Dulce",
      "oneCup": null,
      "oneUnit": 75.0,
    },
    {
      "name": "Mote con Huesillo",
      "amount": 300.0,
      "carb": 55.0,
      "prot": 3.0,
      "calo": 280.0,
      "fat": 0.0,
      "type": "Postre",
      "oneCup": 250.0,
      "oneUnit": null,
    },

    // COMIDA RÁPIDA/TÍPICA
    {
      "name": "Hot Dog",
      "amount": 150.0, 
      "prot": 12.0,
      "calo": 260.0,
      "fat": 14.0,
      "type": "Comida rápida",
      "oneCup": null,
      "oneUnit": 150.0,
    },
    {
      "name": "Sopaipilla",
      "amount": 50.0,
      "carb": 18.0,
      "prot": 2.0,
      "calo": 130.0,
      "fat": 6.0,
      "type": "Comida rápida",
      "oneCup": null,
      "oneUnit": 50.0,
    },
    {
      "name": "Empanada de Pino",
      "amount": 180.0,
      "carb": 45.0,
      "prot": 13.0,
      "calo": 400.0,
      "fat": 18.0,
      "type": "Comida típica",
      "oneCup": null,
      "oneUnit": 180.0,
    },
    {
      "name": "Cazuela",
      "amount": 350.0,
      "carb": 28.0,
      "prot": 22.0,
      "calo": 350.0,
      "fat": 8.0,
      "type": "Comida típica",
      "oneCup": 250.0,
      "oneUnit": null,
    },
    {
      "name": "Porotos con Riendas",
      "amount": 350.0,
      "carb": 45.0,
      "prot": 18.0,
      "calo": 380.0,
      "fat": 7.0,
      "type": "Comida típica",
      "oneCup": 250.0,
      "oneUnit": null,
    },
    {
      "name": "Charquicán",
      "amount": 300.0,
      "carb": 32.0,
      "prot": 15.0,
      "calo": 280.0,
      "fat": 7.0,
      "type": "Comida típica",
      "oneCup": 250.0,
      "oneUnit": null,
    },
    {
      "name": "Pastel de Choclo",
      "amount": 300.0,
      "carb": 55.0,
      "prot": 14.0,
      "calo": 450.0,
      "fat": 18.0,
      "type": "Comida típica",
      "oneCup": 250.0,
      "oneUnit": null,
    },
    {
      "name": "Humita",
      "amount": 180.0,
      "carb": 40.0,
      "prot": 6.0,
      "calo": 230.0,
      "fat": 7.0,
      "type": "Comida típica",
      "oneCup": null,
      "oneUnit": 180.0,
    },
    {
      "name": "Choripán",
      "amount": 170.0,
      "carb": 20.0,
      "prot": 16.0,
      "calo": 300.0,
      "fat": 18.0,
      "type": "Comida típica",
      "oneCup": null,
      "oneUnit": 170.0,
    },
    {
      "name": "Porotos Granados",
      "amount": 350.0,
      "carb": 48.0,
      "prot": 19.0,
      "calo": 350.0,
      "fat": 6.0,
      "type": "Comida típica",
      "oneCup": 250.0,
      "oneUnit": null,
    },

    // SUSHI/COMIDA JAPONESA
    {
      "name": "Sushi",
      "amount": 100.0, // ~4 piezas (25g cada una)
      "carb": 28.0,
      "prot": 6.0,
      "calo": 160.0,
      "fat": 3.0,
      "type": "Comida japonesa",
      "oneCup": 180.0, // 1 taza de arroz de sushi preparado
      "oneUnit": 25.0, // 1 pieza
    },

    // ENSALADAS/VERDURAS
    {
      "name": "Ensalada Chilena",
      "amount": 150.0,
      "carb": 6.0,
      "prot": 1.0,
      "calo": 35.0,
      "fat": 0.0,
      "type": "Ensalada",
      "oneCup": 120.0,
      "oneUnit": null,
    },
    {
      "name": "Ensalada de Papas Mayo",
      "amount": 150.0,
      "carb": 22.0,
      "prot": 2.0,
      "calo": 180.0,
      "fat": 9.0,
      "type": "Ensalada",
      "oneCup": 150.0,
      "oneUnit": null,
    },

    // FRUTA/GRASAS SALUDABLES 
    {
      "name": "Palta",
      "amount": 50.0,
      "carb": 4.0,
      "prot": 1.0,
      "calo": 80.0,
      "fat": 7.0,
      "type": "Fruta",
      "oneCup": 150.0, // 1 taza palta en cubos
      "oneUnit": 200.0, // 1 palta mediana
    },

    // PROTEÍNAS
    {
      "name": "Pollo Asado",
      "amount": 120.0,
      "carb": 0.0,
      "prot": 27.0,
      "calo": 200.0,
      "fat": 8.0,
      "type": "Proteína",
      "oneCup": 140.0,
      "oneUnit": null,
    },
    {
      "name": "Pescado Frito",
      "amount": 120.0,
      "carb": 10.0,
      "prot": 22.0,
      "calo": 310.0,
      "fat": 18.0,
      "type": "Proteína",
      "oneCup": null,
      "oneUnit": 120.0,
    },
    {
      "name": "Reineta a la Plancha",
      "amount": 120.0,
      "carb": 0.0,
      "prot": 25.0,
      "calo": 160.0,
      "fat": 3.0,
      "type": "Proteína",
      "oneCup": null,
      "oneUnit": 120.0,
    },

    // BEBIDAS
    {
      "name": "Leche con Plátano",
      "amount": 250.0,
      "carb": 32.0,
      "prot": 7.0,
      "calo": 200.0,
      "fat": 3.0,
      "type": "Bebida",
      "oneCup": 250.0,
      "oneUnit": null,
    },
  ];

  for (final f in foods) {
    final name = f["name"] as String;
    final exists = await dao.getByName(name);

    if (exists == null) {
      await dao.insert(
        name: name,
        amount: f["amount"] as double,
        measurement: "gramos", // Todas en gramos
        equalsCarb: f["carb"] as double,
        equalsProt: f["prot"] as double,
        equalsCalo: f["calo"] as double,
        equalsFat: f["fat"] as double,
        type: f["type"] as String,
        oneCup: f["oneCup"] as double?,
        oneUnit: f["oneUnit"] as double?,
      );
    }
  }
}
