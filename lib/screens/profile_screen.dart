import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/user_dao.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final db = AppDatabase.instance;
  late final UserDao userDao = UserDao(db);

  // Controladores
  final nameController = TextEditingController();
  final ratioController = TextEditingController();
  final sensController = TextEditingController();

  String? photoPath;
  bool isLoading = true;
  int userId = 1;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await userDao.getUser(userId);

    if (user == null) {
      // Crear usuario inicial
      await userDao.insertUser(name: "Usuario", ratio: null, sensibility: null);
      return _loadUser();
    }

    nameController.text = user.name;
    ratioController.text = user.ratio?.toString() ?? "";
    sensController.text = user.sensibility?.toString() ?? "";
    photoPath = user.photo;

    setState(() {
      isLoading = false;
    });
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        photoPath = picked.path;
      });
    }
  }

  Future<void> saveUser() async {
    final name = nameController.text.trim();
    final ratio = double.tryParse(ratioController.text.trim());
    final sens = double.tryParse(sensController.text.trim());

    await userDao.updateUser(
      id: userId,
      name: name,
      ratio: ratio,
      sensibility: sens,
      photo: photoPath,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Perfil actualizado")),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Perfil"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey.shade300,
                backgroundImage:
                    photoPath != null ? FileImage(File(photoPath!)) : null,
                child: photoPath == null
                    ? const Icon(Icons.camera_alt, size: 40)
                    : null,
              ),
            ),
            const SizedBox(height: 20),

            // NOMBRE
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // RATIO
            TextField(
              controller: ratioController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Ratio (opcional por ahora)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // SENSIBILIDAD
            TextField(
              controller: sensController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: "Sensibilidad (opcional)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // BOTÓN GUARDAR
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Guardar cambios"),
                onPressed: saveUser,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

