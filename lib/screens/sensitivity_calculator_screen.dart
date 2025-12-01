import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/user_dao.dart';

class SensitivityCalculatorScreen extends StatefulWidget {
  const SensitivityCalculatorScreen({super.key});

  @override
  State<SensitivityCalculatorScreen> createState() =>
      _SensitivityCalculatorScreenState();
}

class _SensitivityCalculatorScreenState
    extends State<SensitivityCalculatorScreen> {
  late final UserDao userDao;
  final int userId = 1;

  final _currentGlycemiaController = TextEditingController();
  final _targetGlycemiaController = TextEditingController();

  double? sensitivity;

  @override
  void initState() {
    super.initState();
    userDao = UserDao(AppDatabase.instance);
    _loadSensitivity();
  }

  Future<void> _loadSensitivity() async {
    final user = await userDao.getUser(userId);

    setState(() {
      sensitivity = user?.sensibility;
    });
  }

  void _calculateCorrection() {
    final current =
        double.tryParse(_currentGlycemiaController.text.trim()) ?? 0;
    final target = 
        double.tryParse(_targetGlycemiaController.text.trim()) ?? 0;

    if (current <= 0 || target <= 0) {
      _showMsg("Ingresa valores válidos.");
      return;
    }

    if (sensitivity == null || sensitivity! <= 0) {
      _showMsg("Debes configurar tu sensibilidad en el perfil.");
      return;
    }

    final correction = (current - target) / sensitivity!;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Corrección sugerida"),
        content: Text(
          "Glicemia actual: $current mg/dL\n"
          "Glicemia objetivo: $target mg/dL\n"
          "Sensibilidad: 1u ↓ ${sensitivity!.toStringAsFixed(1)} mg/dL\n\n"
          "👉 Necesitas: ${correction.toStringAsFixed(1)} unidades de insulina.\n\n"
          "⚠ Esto es solo una referencia, sigue siempre indicaciones médicas.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Aceptar"),
          ),
        ],
      ),
    );
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de Sensibilidad"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Calcula cuánta insulina necesitas para corregir tu glicemia alta.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _currentGlycemiaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Glicemia actual (mg/dL)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _targetGlycemiaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Glicemia objetivo (mg/dL)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            if (sensitivity != null)
              Text(
                "Tu sensibilidad actual es: 1u ↓ ${sensitivity!.toStringAsFixed(1)} mg/dL",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _calculateCorrection,
              child: const Text("Calcular corrección"),
            )
          ],
        ),
      ),
    );
  }
}
