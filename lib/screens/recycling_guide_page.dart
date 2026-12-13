import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/recycling_guide.dart';
import '../providers/recycling_guide_provider.dart';

class RecyclingGuidePage extends ConsumerWidget {
  const RecyclingGuidePage({super.key, required this.wasteClass});

  final String wasteClass;

  // Return a clear message based on the Dio error type.
  String _getDioErrorMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The connection timed out. Please try again.';

      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';

      case DioExceptionType.badResponse:
        return 'The server could not provide the information.';

      case DioExceptionType.cancel:
        return 'The request was cancelled.';

      default:
        return 'Something went wrong. Please try again.';
    }
  }

  // Return the local image path for each waste category.
  String? _getCategoryImagePath() {
    switch (wasteClass.toLowerCase().trim()) {
      case 'cardboard':
        return 'assets/images/cardboard.jpg';

      case 'paper':
        return 'assets/images/Paper.jpg';

      case 'plastic':
        return 'assets/images/Plastic.jpg';

      case 'metal':
        return 'assets/images/Metal.jpg';

      case 'glass':
        return 'assets/images/Glass.jpg';

      case 'trash':
        return 'assets/images/Trash.jpg';

      default:
        return null;
    }
  }

  // Show the local image for the detected category.

  // Show the local image for the detected category.
  Widget _buildCategoryImage(BuildContext context) {
    final imagePath = _getCategoryImagePath();
    final colors = Theme.of(context).colorScheme;

    if (imagePath == null) {
      return const SizedBox.shrink();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          maxHeight: 300,
        ),
        color: colors.primaryContainer,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              debugPrint('Image path: $imagePath');
              debugPrint('Image loading error: $error');

              return const Center(
                child: Text('Unable to load local image.'),
              );
            },
          ),
        ),
      ),
    );
  }


  // Show the loading state.
  Widget _buildLoadingState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: Center(
        child: Column(
          children: [
            CircularProgressIndicator(color: colors.primary),
            const SizedBox(height: 16),
            Text(
              'Loading recycling information...',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  // Show the error state with a retry button.
  Widget _buildErrorState(BuildContext context, Object error, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final errorMessage = error is DioException
        ? _getDioErrorMessage(error)
        : 'Unable to load recycling information.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 12),
        child: Column(
          children: [
            const Icon(Icons.cloud_off_outlined, size: 55, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                ref.invalidate(recyclingGuideProvider(wasteClass));
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Show the empty state.
  Widget _buildEmptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25),
      child: Center(
        child: Text(
          'No recycling information available.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }

  // Show the recycling guide content.
  Widget _buildGuideContent(BuildContext context, RecyclingGuide guide) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          guide.title,
          style: textTheme.headlineLarge?.copyWith(fontSize: 23),
        ),

        if (guide.description.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            guide.description,
            style: textTheme.bodyLarge?.copyWith(height: 1.5),
          ),
        ],

        const SizedBox(height: 24),

        Text('About This Material', style: textTheme.titleLarge),

        const SizedBox(height: 10),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            guide.extract,
            style: textTheme.bodyLarge?.copyWith(height: 1.7),
          ),
        ),

        const SizedBox(height: 20),

        Text('Source: Wikipedia', style: textTheme.bodyMedium),
      ],
    );
  }

  // Handle loading, error, and data states using Riverpod.
  Widget _buildInformationSection(
    BuildContext context,
    AsyncValue<RecyclingGuide> guideAsync,
    WidgetRef ref,
  ) {
    return guideAsync.when(
      loading: () => _buildLoadingState(context),
      error: (error, stackTrace) => _buildErrorState(context, error, ref),
      data: (guide) {
        if (guide.extract.trim().isEmpty) {
          return _buildEmptyState(context);
        }

        return _buildGuideContent(context, guide);
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final guideAsync = ref.watch(recyclingGuideProvider(wasteClass));

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Recycling Guide')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              wasteClass.toUpperCase(),
              style: textTheme.bodyMedium?.copyWith(
                color: colors.primary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 16),

            // Local category image.
            _buildCategoryImage(context),

            const SizedBox(height: 24),

            _buildInformationSection(context, guideAsync, ref),
          ],
        ),
      ),
    );
  }
}
