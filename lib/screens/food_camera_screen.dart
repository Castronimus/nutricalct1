import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_list_dao.dart';
import 'package:nutricalct1/screens/food_detail_screen.dart';
import 'package:nutricalct1/services/food_recognition_service.dart';

class FoodCameraScreen extends StatefulWidget {
  const FoodCameraScreen({super.key});

  @override
  State<FoodCameraScreen> createState() => _FoodCameraScreenState();
}

class _FoodCameraScreenState extends State<FoodCameraScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;
  String? _predictedLabel;
  bool _loading = false;

  late final FoodListDao _foodDao;

  @override
  void initState() {
    super.initState();
    final db = AppDatabase.instance;
    _foodDao = FoodListDao(db);
  }

  Future<void> _takePhoto() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
      maxHeight: 600,
    );

    if (picked == null) return;

    setState(() {
      _imageFile = File(picked.path);
      _predictedLabel = null;
      _loading = true;
    });

    try {
      final label = await FoodRecognitionService.instance.predictFood(
        _imageFile!,
      );

      if (!mounted) return;

      if (label == null) {
        setState(() {
          _predictedLabel = "No se pudo reconocer el alimento";
          _loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No se pudo reconocer el alimento.")),
        );
        return;
      }

      setState(() {
        _predictedLabel = label;
      });

      // Buscar en la BD el alimento con ese nombre
      final food = await _foodDao.getByName(label);

      if (!mounted) return;

      if (food == null) {
        setState(() {
          _loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Reconocí: $label, pero no está en tu base de datos de alimentos.',
            ),
          ),
        );
        return;
      }

      // Navegar directamente a la pantalla de detalle
      setState(() {
        _loading = false;
      });

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FoodDetailScreen(food: food)),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al procesar la imagen: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reconocer alimento"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (_imageFile != null)
                Expanded(child: Image.file(_imageFile!, fit: BoxFit.contain))
              else
                const Expanded(
                  child: Center(
                    child: Text(
                      "Toma una foto de tu alimento para reconocerlo",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              if (_loading) const CircularProgressIndicator(),
              if (_predictedLabel != null && !_loading)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    "Reconocido: $_predictedLabel",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Tomar foto"),
                  onPressed: _loading ? null : _takePhoto,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
