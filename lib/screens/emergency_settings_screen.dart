import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmergencySettingsScreen extends StatefulWidget {
  const EmergencySettingsScreen({super.key});

  @override
  State<EmergencySettingsScreen> createState() =>
      _EmergencySettingsScreenState();
}

class _EmergencySettingsScreenState extends State<EmergencySettingsScreen> {
  final TextEditingController smsController = TextEditingController();
  final TextEditingController waController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    smsController.text = prefs.getString('emergency_sms') ?? '';
    waController.text = prefs.getString('emergency_wa') ?? '';
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('emergency_sms', smsController.text.trim());
    await prefs.setString('emergency_wa', waController.text.trim());

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contacto de emergencia guardado.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurar contacto de emergencia')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: smsController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Número para SMS',
                hintText: 'Ej: 56912345678',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: waController,
              decoration: const InputDecoration(
                labelText: 'Número o link de WhatsApp',
                hintText: 'Ej: 56912345678 o https://chat.whatsapp.com/XXXXX',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _saveData, child: const Text('Guardar')),
          ],
        ),
      ),
    );
  }
}
