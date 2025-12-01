import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/dates_dao.dart';

class HistorialComidaScreen extends StatefulWidget {
  const HistorialComidaScreen({super.key});

  @override
  State<HistorialComidaScreen> createState() => _HistorialComidaScreenState();
}

class _HistorialComidaScreenState extends State<HistorialComidaScreen> {
  late final DatesDao datesDao;
  List<DatesTable> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    final db = AppDatabase.instance;
    datesDao = DatesDao(db);
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final data = await datesDao.getAllHistory();
    setState(() {
      _items = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de comida'),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? const Center(
                  child: Text('Todavía no hay historial de comidas'),
                )
              : ListView.separated(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, index) {
                    final item = _items[index];
                    final dayTime = "${item.day} · ${item.time}";
                    final macros =
                        "${item.carbohydrates.toStringAsFixed(1)} carb · "
                        "${item.calories.toStringAsFixed(0)} cal · "
                        "${item.proteins.toStringAsFixed(1)} prot · "
                        "${item.fat.toStringAsFixed(1)} grasa";

                    return ListTile(
                      title: Text(dayTime,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            item.foods,
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            macros,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
