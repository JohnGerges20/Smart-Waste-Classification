import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_core/tflite_core.dart';

class WastePrediction {
  final String label;
  final double confidence;

  const WastePrediction({required this.label, required this.confidence});
}

class WasteClassifier {
  static final WasteClassifier instance = WasteClassifier();

  Interpreter? _interpreter;
  List<String> _classNames = [];

  bool get isLoaded => _interpreter != null;

  List<String> get classNames => _classNames;

  // Load the model and class names.
  Future<void> loadModel() async {
    if (_interpreter != null) return;

    final interpreter = await Interpreter.fromAsset(
      'assets/models/waste_model.tflite',
    );

    try {
      final jsonString = await rootBundle.loadString(
        'assets/models/class_names.json',
      );

      final decodedJson = jsonDecode(jsonString);

      if (decodedJson is! List ||
          !decodedJson.every((name) => name is String)) {
        throw const FormatException('Invalid class_names.json format.');
      }

      final classNames = decodedJson.cast<String>();

      final inputShape = interpreter.getInputTensor(0).shape;
      final outputShape = interpreter.getOutputTensor(0).shape;

      if (inputShape.toString() != '[1, 128, 128, 3]') {
        throw Exception('Unexpected input shape: $inputShape');
      }

      if (outputShape.toString() != '[1, 6]') {
        throw Exception('Unexpected output shape: $outputShape');
      }

      if (classNames.length != outputShape[1]) {
        throw Exception('Number of classes does not match model output.');
      }

      _interpreter = interpreter;
      _classNames = List<String>.from(classNames);
    } catch (e) {
      interpreter.close();
      rethrow;
    }
  }

  // Prepare image using resize and black padding.
  img.Image _preprocessImage(img.Image originalImage) {
    const int targetSize = 128;

    final width = originalImage.width;
    final height = originalImage.height;

    final scale = (targetSize / width < targetSize / height)
        ? targetSize / width
        : targetSize / height;

    final newWidth = (width * scale).toInt();
    final newHeight = (height * scale).toInt();

    final resizedImage = img.copyResize(
      originalImage,
      width: newWidth,
      height: newHeight,
      interpolation: img.Interpolation.average,
    );

    // Create a black 128x128 image.
    final canvas = img.Image(
      width: targetSize,
      height: targetSize,
      numChannels: 3,
    );

    // Center the resized image.
    final offsetX = (targetSize - newWidth) ~/ 2;
    final offsetY = (targetSize - newHeight) ~/ 2;

    img.compositeImage(canvas, resizedImage, dstX: offsetX, dstY: offsetY);

    return canvas;
  }

  // Run image classification.
  Future<WastePrediction> classifyImage(File imageFile) async {
    final interpreter = _interpreter;

    if (interpreter == null) {
      throw Exception('Model is not loaded.');
    }

    // Read and decode the selected image.
    final imageBytes = await imageFile.readAsBytes();

    final decodedImage = img.decodeImage(imageBytes);

    if (decodedImage == null) {
      throw Exception('Unable to decode selected image.');
    }

    // Correct image orientation.
    final orientedImage = img.bakeOrientation(decodedImage);

    // Resize and add padding.
    final processedImage = _preprocessImage(orientedImage);

    // Convert image into model input: [1, 128, 128, 3].
    final input = [
      List.generate(
        128,
        (y) => List.generate(128, (x) {
          final pixel = processedImage.getPixel(x, y);

          return [pixel.r.toDouble(), pixel.g.toDouble(), pixel.b.toDouble()];
        }),
      ),
    ];

    // Model output: [1, 6].
    final output = [List<double>.filled(_classNames.length, 0.0)];

    interpreter.run(input, output);

    // Find the class with the highest probability.
    int bestIndex = 0;

    for (int i = 1; i < output[0].length; i++) {
      if (output[0][i] > output[0][bestIndex]) {
        bestIndex = i;
      }
    }

    return WastePrediction(
      label: _classNames[bestIndex],
      confidence: output[0][bestIndex],
    );
  }

  // Close the model when it is no longer needed.
  void close() {
    _interpreter?.close();
    _interpreter = null;
    _classNames = [];
  }
}
