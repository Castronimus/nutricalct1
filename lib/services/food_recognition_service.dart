import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class FoodRecognitionService {
  FoodRecognitionService._internal();
  static final FoodRecognitionService instance =
      FoodRecognitionService._internal();

  Interpreter? _interpreter;
  List<String> _labels = [];
  final int _inputSize = 224; // 224x224 (cómo en el modelo)
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    // Cargar modelo .tflite
    final modelData = await rootBundle.load(
      'assets/ml/modelo_comida_effnet_finetuned.tflite',
    );
    _interpreter = await Interpreter.fromBuffer(modelData.buffer.asUint8List());

    // Cargar labels
    final rawLabels = await rootBundle.loadString('assets/ml/labels.txt');
    _labels = rawLabels
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    _initialized = true;
  }

  /// Toma un archivo de imagen, lo prepara, lo pasa por el modelo y
  /// devuelve el nombre de la clase con mayor probabilidad.
  Future<String?> predictFood(File imageFile) async {
    await init();
    if (_interpreter == null || _labels.isEmpty) return null;

    // Leer bytes de la imagen
    final bytes = await imageFile.readAsBytes();
    img.Image? oriImage = img.decodeImage(bytes);
    if (oriImage == null) return null;

    // Redimensionar a 224x224
    final resized = img.copyResize(
      oriImage,
      width: _inputSize,
      height: _inputSize,
    );

    // Crear input [1, 224, 224, 3]
    final input = List.generate(
      1,
      (_) => List.generate(
        _inputSize,
        (y) => List.generate(_inputSize, (x) {
          final pixel = resized.getPixel(x, y);

          final r = pixel.r.toDouble();
          final g = pixel.g.toDouble();
          final b = pixel.b.toDouble();

          // No normalizamos, dejamos 0–255.
          // El modelo ya tiene keras.applications.efficientnet.preprocess_input adentro.
          return [r, g, b];
        }),
      ),
    );

    // Output [1, numClasses]
    final output = List.generate(1, (_) => List.filled(_labels.length, 0.0));

    _interpreter!.run(input, output);

    final scores = output[0];
    int maxIdx = 0;
    double maxScore = -double.infinity;
    for (int i = 0; i < scores.length; i++) {
      if (scores[i] > maxScore) {
        maxScore = scores[i];
        maxIdx = i;
      }
    }

    // Si la confianza es muy baja, devolver null
    final confidence = maxScore;
    if (confidence < 0.3) {
      // por ejemplo, menor a 30% de confianza
      return null;
    }

    return _labels[maxIdx];
  }
}
