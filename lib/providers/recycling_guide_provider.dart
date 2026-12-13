import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/recycling_guide.dart';
import '../services/recycling_guide_service.dart';

// Provides the recycling guide service.
final recyclingGuideServiceProvider = Provider<RecyclingGuideService>(
  (ref) => RecyclingGuideService(),
);

// Fetches recycling information for a specific waste category.
final recyclingGuideProvider = FutureProvider.family<RecyclingGuide, String>((
  ref,
  wasteClass,
) {
  final service = ref.watch(recyclingGuideServiceProvider);

  return service.fetchGuide(wasteClass);
});
