import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_cart_dao.dart';
import 'package:nutricalct1/database/dao/user_dao.dart';
import 'package:nutricalct1/database/dao/dates_dao.dart';

class PantallaCarrito extends StatefulWidget {
  const PantallaCarrito({super.key});

  @override
  State<PantallaCarrito> createState() => _PantallaCarritoState();
}

class _PantallaCarritoState extends State<PantallaCarrito> {
  late final UserDao userDao;
  late final FoodCartDao cartDao;
  late final DatesDao datesDao;

  final int userId = 1;

  List<FoodCartTable> items = [];

  double totalCarbs = 0;
  double totalCalories = 0;
  double totalProteins = 0;
  double totalFat = 0;

  @override
  void initState() {
    super.initState();
    final db = AppDatabase.instance;
    cartDao = FoodCartDao(db);
    userDao = UserDao(db);
    datesDao = DatesDao(db);
    _loadCart();
  }

  Future<void> _loadCart() async {
    final data = await cartDao.getAll();
    setState(() {
      items = data;
    });
    _calculateTotals();
  }

  void _calculateTotals() {
    double carbs = 0;
    double cal = 0;
    double prot = 0;
    double fat = 0;

    for (final item in items) {
      carbs += item.carbohydrates;
      cal += item.calories;
      prot += item.proteins;
      fat += item.fat;
    }

    setState(() {
      totalCarbs = carbs;
      totalCalories = cal;
      totalProteins = prot;
      totalFat = fat;
    });
  }

  // Registrar ingesta en la tabla `dates`
  Future<void> _registerIntake() async {
    if (items.isEmpty) return;

    // Fecha y hora actual
    final now = DateTime.now();
    final day =
        "${now.year.toString().padLeft(4, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.day.toString().padLeft(2, '0')}";
    final time =
        "${now.hour.toString().padLeft(2, '0')}:"
        "${now.minute.toString().padLeft(2, '0')}";

    // Construimos texto con los alimentos
    final foods = items
        .map((item) {
          final isInt = item.amount == item.amount.roundToDouble();
          final amountDisplay = isInt
              ? item.amount.toInt().toString()
              : item.amount.toStringAsFixed(1);
          return "${item.name} ($amountDisplay ${item.measurement})";
        })
        .join(", ");

    await datesDao.insert(
      day: day,
      time: time,
      foods: foods,
      carbohydrates: totalCarbs,
      proteins: totalProteins,
      calories: totalCalories,
      fat: totalFat,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ingesta registrada en el historial')),
    );
  }

  Future<void> _calculateInsulin() async {
    if (items.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('El carrito está vacío')));
      return;
    }

    // Aseguramos que los totales estén al día
    _calculateTotals();

    // Obtener usuario y ratio
    final user = await userDao.getUser(userId);
    final ratio = user?.ratio;

    if (ratio == null || ratio <= 0) {
      // No permitir cálculo sin ratio válido
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Ratio no configurado'),
          content: const Text(
            'Para calcular una dosis de insulina necesitas establecer tu ratio '
            'en el perfil. Ve a tu perfil y configura un valor de ratio válido.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );
      return;
    }

    final insulinUnits = totalCarbs / ratio;

    // Mostrar resultado y esperar decisión del usuario
    final accepted =
        await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Dosis estimada de insulina'),
            content: Text(
              'Carbohidratos totales: ${totalCarbs.toStringAsFixed(1)} g\n'
              'Ratio: 1u por ${ratio.toStringAsFixed(1)} g de carbohidratos\n\n'
              '👉 Dosis estimada: ${insulinUnits.toStringAsFixed(1)} unidades de insulina.\n\n'
              '⚠ Este resultado es solo una referencia y no reemplaza las indicaciones de tu equipo médico.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Aceptar'),
              ),
            ],
          ),
        ) ??
        false;

    // Si el usuario presionó Aceptar, registramos la ingesta en `dates`
    if (accepted) {
      await _registerIntake();
    }
  }

  Future<void> _confirmAndClearCart() async {
    if (items.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('El carrito ya está vacío')));
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Vaciar carrito'),
        content: const Text(
          '¿Estás seguro de que quieres eliminar todos los alimentos del carrito?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Vaciar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await cartDao.clear();
      await _loadCart();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Carrito vaciado')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carrito'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Carrito',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 4),
              const Divider(),
              const SizedBox(height: 8),

              // Lista de items
              if (items.isEmpty)
                const Expanded(
                  child: Center(child: Text('El carrito está vacío')),
                )
              else
                Expanded(
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (_, index) {
                      final item = items[index];

                      final isInt = item.amount == item.amount.roundToDouble();
                      final amountDisplay = isInt
                          ? item.amount.toInt().toString()
                          : item.amount.toStringAsFixed(1);

                      final amountStr = "$amountDisplay ${item.measurement}";

                      final detail =
                          "${item.carbohydrates.toStringAsFixed(2)} carb/"
                          "${item.calories.toStringAsFixed(0)} cal/"
                          "${item.proteins.toStringAsFixed(2)} prot/"
                          "${item.fat.toStringAsFixed(2)} grasa";

                      return ListTile(
                        leading: const Icon(Icons.restaurant_menu),
                        title: Text(
                          "${item.name} ($amountStr)",
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text(detail),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await cartDao.delete(item.id);
                            _loadCart();
                          },
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 8),

              // Sección Total
              const Center(
                child: Text(
                  'Total',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 4),
              const Divider(),
              const SizedBox(height: 8),

              Text(
                "Carbohidratos: ${totalCarbs.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                "Calorías: ${totalCalories.toStringAsFixed(0)}",
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                "Proteínas: ${totalProteins.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                "Grasas: ${totalFat.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 16),

              // Botón calcular
              SizedBox(
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    foregroundColor: Colors.black,
                  ),
                  onPressed: _calculateInsulin,
                  child: const Text(
                    'CALCULAR',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              SizedBox(
                height: 40,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  onPressed: _confirmAndClearCart,
                  child: const Text(
                    'VACIAR CARRITO',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Center(child: Icon(Icons.shopping_cart, size: 40)),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
