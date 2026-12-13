import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../services/waste_classifier.dart';

class ClassificationPage extends StatefulWidget {
  const ClassificationPage({super.key});

  @override
  State<ClassificationPage> createState() => _ClassificationPageState();
}

class _ClassificationPageState extends State<ClassificationPage> {
  File? _selectedImage;
  String? _predictedClass;
  double? _confidence;

  bool _isAnalyzing = false;

  // Select an image from the gallery.
  Future<void> _pickImage() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );

      if (!mounted || image == null) return;

      setState(() {
        _selectedImage = File(image.path);
        _predictedClass = null;
        _confidence = null;
      });
    } catch (e) {
      debugPrint('Image Selection Error: $e');

      if (!mounted) return;

      _showMessage('Unable to select image. Please try again.');
    }
  }

  // Analyze the selected image using the trained model.
  Future<void> _analyzeImage() async {
    if (_selectedImage == null) {
      _showMessage('Please select an image first.');
      return;
    }

    if (!WasteClassifier.instance.isLoaded) {
      _showMessage('Waste model is not loaded.');
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _predictedClass = null;
      _confidence = null;
    });

    try {
      final prediction = await WasteClassifier.instance.classifyImage(
        _selectedImage!,
      );

      if (!mounted) return;

      setState(() {
        _predictedClass = prediction.label;
        _confidence = prediction.confidence;
      });
    } catch (e) {
      debugPrint('Classification Error: $e');

      if (!mounted) return;

      _showMessage('Unable to analyze image. Please try again.');
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  // Display a message using a SnackBar.
  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPageHeading(context),
              const SizedBox(height: 24),
              _buildImagePreview(context),
              const SizedBox(height: 22),
              _buildChooseImageButton(context),
              const SizedBox(height: 12),
              _buildAnalyzeButton(context),
              const SizedBox(height: 30),
              _buildResultSection(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Build the custom app bar.
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      toolbarHeight: 76,
      titleSpacing: 20,
      title: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.recycling_rounded,
              size: 29,
              color: colors.onPrimary,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Smart Waste',
                style: textTheme.titleLarge?.copyWith(
                  fontSize: 21,
                  letterSpacing: 0.3,
                  color: colors.onPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'WASTE CLASSIFICATION',
                style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 1.2,
                  color: colors.onPrimary.withValues(alpha: 0.7),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Build the page heading.
  Widget _buildPageHeading(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Classify Your Waste', style: textTheme.headlineLarge),
        const SizedBox(height: 8),
        Text(
          'Upload an image and let AI identify its waste category.',
          style: textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
      ],
    );
  }

  // Build the image preview section.
  Widget _buildImagePreview(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 420),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant, width: 1.5),
      ),
      child: _selectedImage == null
          ? _buildEmptyImagePlaceholder(context)
          : ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.file(
                _selectedImage!,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    height: 300,
                    child: Center(
                      child: Text('Unable to display selected image.'),
                    ),
                  );
                },
              ),
            ),
    );
  }

  // Build the placeholder shown before selecting an image.
  Widget _buildEmptyImagePlaceholder(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: 300,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              color: colors.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.add_photo_alternate_outlined,
              size: 43,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 18),
          Text('No Image Selected', style: textTheme.titleMedium),
          const SizedBox(height: 7),
          Text(
            'Choose an image from your gallery',
            style: textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
        ],
      ),
    );
  }

  // Build the choose image button.
  Widget _buildChooseImageButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: OutlinedButton.icon(
        onPressed: _isAnalyzing ? null : _pickImage,
        icon: const Icon(Icons.photo_library_outlined, size: 22),
        label: const Text(
          'Choose Image',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          backgroundColor: colors.surface,
          side: BorderSide(color: colors.primary, width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // Build the analyze button.
  Widget _buildAnalyzeButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: _isAnalyzing ? null : _analyzeImage,
        icon: _isAnalyzing
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: colors.onPrimary,
                  strokeWidth: 2,
                ),
              )
            : const Icon(Icons.auto_awesome, size: 21),
        label: Text(
          _isAnalyzing ? 'Analyzing...' : 'Analyze Image',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.primary.withValues(alpha: 0.7),
          disabledForegroundColor: colors.onPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // Build the classification result section.
  Widget _buildResultSection(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.analytics_outlined, color: colors.primary, size: 25),
            const SizedBox(width: 10),
            Text('Classification Result', style: textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 15),
        _buildResultCard(context),
      ],
    );
  }

  // Build the result card.
  Widget _buildResultCard(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: _predictedClass == null || _confidence == null
          ? _buildWaitingResult(context)
          : _buildPredictionResult(context),
    );
  }

  // Build the waiting or analyzing result state.
  Widget _buildWaitingResult(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.pending_actions_rounded,
            color: colors.primary,
            size: 30,
          ),
        ),
        const SizedBox(height: 13),
        Text(
          _isAnalyzing ? 'Analyzing Your Image' : 'Waiting for Analysis',
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: 7),
        Text(
          _isAnalyzing
              ? 'Please wait while AI identifies your waste.'
              : 'Your classification result will appear here.',
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(fontSize: 13, height: 1.5),
        ),
      ],
    );
  }

  // Build the prediction result.
  Widget _buildPredictionResult(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detected Category',
          style: textTheme.bodyMedium?.copyWith(fontSize: 13),
        ),
        const SizedBox(height: 8),
        Text(
          _predictedClass!.toUpperCase(),
          style: textTheme.titleLarge?.copyWith(
            fontSize: 25,
            color: colors.primary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Confidence: ${(_confidence! * 100).toStringAsFixed(2)}%',
          style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 20),
        _buildLearnMoreButton(context),
      ],
    );
  }

  // Build the button that opens the recycling guide.
  Widget _buildLearnMoreButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () {
          context.push('/recycling-guide/$_predictedClass');
        },
        icon: const Icon(Icons.recycling_rounded),
        label: const Text(
          'Learn More',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
