import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_cart_dao.dart';

class FoodDetailScreen extends StatefulWidget {
  final FoodListTable food;

  const FoodDetailScreen({super.key, required this.food});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  late TextEditingController _amountController;

  // DAO del carrito
  late final FoodCartDao cartDao;

  String _selectedMeasurement = 'Gramos';

  List<String> _availableUnits = [];

  double _effectiveGrams = 0;

  // Valores calculados
  double carbs = 0;
  double proteins = 0;
  double fats = 0;
  double calories = 0;

  void _buildAvailableUnits() {
    _availableUnits = ['Gramos']; // Siempre disponible

    final f = widget.food;

    if (f.oneCup != null && f.oneCup! > 0) {
      _availableUnits.add('Taza');
    }
    if (f.oneUnit != null && f.oneUnit! > 0) {
      _availableUnits.add('Unidad');
    }
    if (f.onePack != null && f.onePack! > 0) {
      _availableUnits.add('Paquetes');
    }

    // Aseguramos que la selección actual sea válida
    if (!_availableUnits.contains(_selectedMeasurement)) {
      _selectedMeasurement = _availableUnits.first;
    }
  }

  @override
  void initState() {
    super.initState();

    _amountController = TextEditingController(
      text: widget.food.amount.toString(),
    );

    // Obtener instancia de DB y DAO
    final db = AppDatabase.instance;
    cartDao = FoodCartDao(db);

    // Construir unidades disponibles
    _buildAvailableUnits();

    // Calcular valores iniciales
    _calculateNutrition();

    _amountController.addListener(_calculateNutrition);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  // Cconvierte la cantidad ingresada por el usuario a GRAMOS,
  // según la unidad seleccionada y las columnas oneCup / oneUnit / onePack
  double? _convertToGrams(double userUnits) {
    // userUnits = lo que el usuario escribió en el TextField
    final food = widget.food;

    switch (_selectedMeasurement) {
      case 'Gramos':
        // Lo que escribió ya son gramos
        return userUnits;

      case 'Taza':
        final cupGrams = food.oneCup;
        if (cupGrams == null || cupGrams <= 0) {
          _showSnackOnce(
            'No hay información de cuántos gramos tiene 1 taza para este alimento.',
          );
          return null;
        }
        return userUnits * cupGrams;

      case 'Unidad':
        final unitGrams = food.oneUnit;
        if (unitGrams == null || unitGrams <= 0) {
          _showSnackOnce(
            'No hay información de cuántos gramos tiene 1 unidad para este alimento.',
          );
          return null;
        }
        return userUnits * unitGrams;

      case 'Paquetes':
        final packGrams = food.onePack;
        if (packGrams == null || packGrams <= 0) {
          _showSnackOnce(
            'No hay información de cuántos gramos tiene 1 paquete para este alimento.',
          );
          return null;
        }
        return userUnits * packGrams;

      default:
        return userUnits;
    }
  }

  bool _showedMissingInfoSnack = false;
  void _showSnackOnce(String message) {
    if (_showedMissingInfoSnack) return;
    _showedMissingInfoSnack = true;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Regla de 3 con gramos
  void _calculateNutrition() {
    _showedMissingInfoSnack = false;

    final baseAmount = widget.food.amount; // ej: 100 g base
    final userUnits = double.tryParse(_amountController.text) ?? 0;

    if (userUnits <= 0) {
      setState(() {
        _effectiveGrams = 0;
        carbs = proteins = fats = calories = 0;
      });
      return;
    }

    final grams = _convertToGrams(userUnits);
    if (grams == null || grams <= 0) {
      setState(() {
        _effectiveGrams = 0;
        carbs = proteins = fats = calories = 0;
      });
      return;
    }

    setState(() {
      _effectiveGrams = grams;

      carbs = (widget.food.equalsToThisCarb * grams) / baseAmount;
      proteins = (widget.food.equalsToThisProt * grams) / baseAmount;
      fats = (widget.food.equalsToThisFat * grams) / baseAmount;
      calories = (widget.food.equalsToThisCalo * grams) / baseAmount;
    });
  }

  Future<void> _addToCart() async {
    final userUnits = double.tryParse(_amountController.text) ?? 0;

    if (userUnits <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingrese una cantidad válida")),
      );
      return;
    }

    // Aseguramos que los cálculos estén actualizados
    _calculateNutrition();

    if (_effectiveGrams <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "No se pudo calcular la cantidad en gramos para esta unidad. "
            "Verifique la cantidad o configure las porciones (taza/unidad/paquete) en la base de datos.",
          ),
        ),
      );
      return;
    }

    await cartDao.insert(
      name: widget.food.name,
      carbohydrates: carbs,
      amount: userUnits,
      measurement: _selectedMeasurement.toLowerCase(),
      proteins: proteins,
      calories: calories,
      fat: fats,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Alimento agregado al carrito")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    // Generar imagen dinámica
    String imageFileName =
        food.name
            .toLowerCase()
            .replaceAll(" ", "_")
            .replaceAll("á", "a")
            .replaceAll("é", "e")
            .replaceAll("í", "i")
            .replaceAll("ó", "o")
            .replaceAll("ú", "u")
            .replaceAll("ñ", "n") +
        ".jpg";

    String imagePath = "assets/images/foods/$imageFileName";

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(food.name),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 8),

              const SizedBox(height: 12),

              // IMAGEN
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade200,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Text(
                        'Sin imagen',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // NOMBRE
              Text(
                food.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 12),

              // CANTIDAD
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Cantidad',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Ej: 100",
                ),
              ),

              const SizedBox(height: 8),

              // UNIDAD
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Unidad',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ),
              const SizedBox(height: 4),
              DropdownButtonFormField<String>(
                value: _selectedMeasurement,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: _availableUnits
                    .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedMeasurement = value;
                  });
                  _calculateNutrition(); // recalculamos al cambiar de unidad
                },
              ),

              const SizedBox(height: 20),

              // RESULTADOS NUTRICIONALES
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Usted va a consumir de ${food.name}:",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text("- ${carbs.toStringAsFixed(1)} carbohidratos"),
                      Text("- ${calories.toStringAsFixed(1)} calorías"),
                      Text("- ${proteins.toStringAsFixed(1)} proteínas"),
                      Text("- ${fats.toStringAsFixed(1)} grasas totales"),
                      const SizedBox(height: 8),
                      Text(
                        "(Equivalente a ${_effectiveGrams.toStringAsFixed(1)} g)",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Column(
                children: [
                  IconButton(
                    iconSize: 40,
                    onPressed: _addToCart,
                    icon: const Icon(Icons.shopping_cart),
                  ),
                  const Text(
                    'Agregar al carrito',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
