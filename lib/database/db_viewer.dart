import 'package:flutter/material.dart';
import 'package:drift_db_viewer/drift_db_viewer.dart';
import 'package:flutter/foundation.dart';
import 'app_database.dart';
import 'package:nutricalct1/screens/food_list_crud_screen.dart';

class DbViewerButton extends StatelessWidget {
  const DbViewerButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) return const SizedBox.shrink();

    final db = AppDatabase.instance;

    return PopupMenuButton<String>(
      icon: const Icon(Icons.storage),
      onSelected: (value) {
        if (value == 'db') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DriftDbViewer(db)),
          );
        } else if (value == 'crud') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FoodListCrudScreen()),
          );
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'db',
          child: Text('Ver base de datos'),
        ),
        const PopupMenuItem(
          value: 'crud',
          child: Text('CRUD alimentos'),
        ),
      ],
    );
  }
}
