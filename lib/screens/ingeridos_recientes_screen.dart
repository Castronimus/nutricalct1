import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/dates_dao.dart';
import 'package:nutricalct1/database/dao/food_list_dao.dart';
import 'package:nutricalct1/screens/food_detail_screen.dart';

class IngeridosRecientesScreen extends StatefulWidget {
  const IngeridosRecientesScreen({super.key});

  @override
  State<IngeridosRecientesScreen> createState() =>
      _IngeridosRecientesScreenState();
}

class _IngeridosRecientesScreenState extends State<IngeridosRecientesScreen> {
  late final DatesDao datesDao;
  late final FoodListDao foodListDao;

  bool _loading = true;
  List<String> _recentFoods = [];

  @override
  void initState() {
    super.initState();
    final db = AppDatabase.instance;
    datesDao = DatesDao(db);
    foodListDao = FoodListDao(db);
    _loadRecentFoods();
  }

  /// Lee los últimos registros de `dates` y extrae los nombres de alimentos
  Future<void> _loadRecentFoods() async {
    final rows = await datesDao.getRecent(limit: 20);

    // Usamos LinkedHashSet para mantener orden y evitar duplicados
    final LinkedHashSet<String> names = LinkedHashSet();

    for (final row in rows) {
      // row.foods viene con formato tipo:
      // "Arroz (1 taza), Fideos (100 g)"
      final parts = row.foods.split(',');

      for (var raw in parts) {
        var namePart = raw.trim();

        // Si tiene "(", nos quedamos con lo anterior al paréntesis
        final idx = namePart.indexOf('(');
        if (idx != -1) {
          namePart = namePart.substring(0, idx).trim();
        }

        if (namePart.isNotEmpty) {
          names.add(namePart);
        }
      }
    }

    setState(() {
      _recentFoods = names.toList();
      _loading = false;
    });
  }

  /// Al tocar un alimento, buscamos su FoodListTable y vamos a FoodDetailScreen
  Future<void> _openFood(String name) async {
    final food = await foodListDao.getByName(name);

    if (food == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No se encontró información detallada para "$name". '
            'Revisa la tabla de alimentos.',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FoodDetailScreen(food: food),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingeridos recientemente'),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _recentFoods.isEmpty
              ? const Center(
                  child: Text(
                    'Aún no hay alimentos ingeridos recientemente.',
                  ),
                )
              : ListView.separated(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  itemCount: _recentFoods.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, index) {
                    final name = _recentFoods[index];
                    return ListTile(
                      leading: const Icon(Icons.history),
                      title: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openFood(name),
                    );
                  },
                ),
    );
  }
}
