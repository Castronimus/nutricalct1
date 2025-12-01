import 'package:flutter/material.dart';
import 'package:nutricalct1/screens/sensitivity_calculator_screen.dart';
import 'package:nutricalct1/screens/insulin_reminders_screen.dart';
import 'package:nutricalct1/screens/diabetes_guide_screen.dart';

class Nutricalct1HomeScreen extends StatefulWidget {
  const Nutricalct1HomeScreen({super.key});

  @override
  State<Nutricalct1HomeScreen> createState() => _Nutricalct1HomeScreenState();
}

class _Nutricalct1HomeScreenState extends State<Nutricalct1HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Recordatorios de Insulina
          HomeButton(
            text: 'Recordatorios de Insulina',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const InsulinRemindersScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),

          HomeButton(
            text: 'Guía Diabetes',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DiabetesGuideScreen()),
              );
            },
          ),
          const SizedBox(height: 12),

          HomeButton(
            text: 'Calculadora de Sensibilidad',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SensitivityCalculatorScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          HomeButton(
            text: 'Registro de comidas/Glicemias + Reportes (en progreso...)',
            onTap: () {
              // En progreso...
            },
          ),
        ],
      ),
    );
  }
}

// Botón reutilizable del centro
class HomeButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const HomeButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: OutlinedButton(onPressed: onTap ?? () {}, child: Text(text)),
    );
  }
}
