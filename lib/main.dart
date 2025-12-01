import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/user_dao.dart';
import 'package:nutricalct1/database/db_viewer.dart';
import 'package:nutricalct1/database/seed_data.dart';
import 'package:nutricalct1/screens/nutricalct1_home_screen.dart';
import 'package:nutricalct1/screens/pantalla_alimentos.dart';
import 'package:nutricalct1/screens/profile_screen.dart';
import 'package:nutricalct1/screens/emergency_screen.dart';
import 'package:nutricalct1/notifications/notification_service.dart';
import 'dart:io';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar notificaciones
  await NotificationService.instance.init();

  // Insertamos alimentos base (solo si no existen)
  await seedFoods();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final db = AppDatabase.instance;
  late final UserDao userDao = UserDao(db);

  String? photoPath;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = await userDao.getUser(1);

    setState(() {
      photoPath = user?.photo;
    });
  }

  // Recargar datos al volver desde la pantalla de perfil
  Future<void> _navigateToPerfil() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );

    _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: _navigateToPerfil,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: photoPath != null
                  ? FileImage(File(photoPath!))
                  : const AssetImage('assets/images/peeb.png') as ImageProvider,
            ),
          ),
        ),
        actions: const [DbViewerButton()],
      ),

      body: const Nutricalct1HomeScreen(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            // Emergencia
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const EmergencyScreen()),
            );
          } else if (index == 1) {
            // Inicio
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PantallaAlimentos()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Emergencia'),
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Inicio'),
          BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'Alimentos'),
        ],
      ),
    );
  }
}
