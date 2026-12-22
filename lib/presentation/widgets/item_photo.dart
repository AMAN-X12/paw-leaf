import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/providers.dart';

/// Shows a saved photo of a pet or plant (index 0 = newest),
/// or the [fallback] widget when there is no such photo.
class ItemPhoto extends ConsumerWidget {
  const ItemPhoto({
    super.key,
    required this.itemId,
    required this.fallback,
    this.index = 0,
  });

  final String itemId;
  final Widget fallback;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(photosProvider(itemId)).value;
    if (photos == null || photos.length <= index) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.memory(
        photos[index].bytes,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        semanticLabel: 'Photo from ${photos[index].label}',
      ),
    );
  }
}
