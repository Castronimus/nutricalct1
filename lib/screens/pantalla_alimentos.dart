import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_list_dao.dart';
import 'package:nutricalct1/screens/food_detail_screen.dart';
import 'package:nutricalct1/screens/pantalla_carrito.dart';
import 'package:nutricalct1/screens/historial_comida_screen.dart';
import 'package:nutricalct1/screens/ingeridos_recientes_screen.dart';
import 'package:nutricalct1/screens/food_camera_screen.dart';

class PantallaAlimentos extends StatefulWidget {
  const PantallaAlimentos({super.key});

  @override
  State<PantallaAlimentos> createState() => _PantallaAlimentosState();
}

class _PantallaAlimentosState extends State<PantallaAlimentos> {
  late final AppDatabase _db;
  late final FoodListDao _dao;

  final TextEditingController _searchController = TextEditingController();

  List<FoodListTable> _foodResults = [];
  String? _message;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _db = AppDatabase.instance;
    _dao = FoodListDao(_db);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchFood() async {
    final query = _searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        _foodResults = [];
        _message = 'Escribe el nombre de un alimento.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _message = null;
    });

    try {
      final results = await _dao.searchByNameContains(query);

      setState(() {
        _foodResults = results;

        if (results.isEmpty) {
          _message = 'No se encontraron alimentos para "$query".';
        }
      });
    } catch (e) {
      setState(() {
        _foodResults = [];
        _message = 'Error al buscar: $e';
      });
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alimentos")),
      body: SafeArea(
        child: Column(
          children: [
            // Búsqueda
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Búsqueda de alimentos',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: _searchFood,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onSubmitted: (_) => _searchFood(),
              ),
            ),

            if (_loading) const CircularProgressIndicator(),

            if (_message != null)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  _message!,
                  style: const TextStyle(color: Colors.grey),
                ),
              ),

            // Resultado de búsqueda
            if (_foodResults.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _foodResults.length,
                  itemBuilder: (context, index) {
                    final food = _foodResults[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      elevation: 2,
                      child: ListTile(
                        title: Text(
                          food.name,
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          "${food.amount} ${food.measurement} — ${food.equalsToThisCalo} kcal",
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FoodDetailScreen(food: food),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),

            const Spacer(),

            // Botón ovalado
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FoodCameraScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.camera_alt),
                    ),
                    const SizedBox(width: 24),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PantallaCarrito(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),

      bottomNavigationBar: SizedBox(
        height: 53,
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HistorialComidaScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Historial de comida',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.amber.shade200,
                child: TextButton(
                  onPressed: () {
                    // ya estás en Alimentos, no hace nada
                  },
                  child: const Text('Alimentos', textAlign: TextAlign.center),
                ),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const IngeridosRecientesScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Ingeridos Recientemente',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
