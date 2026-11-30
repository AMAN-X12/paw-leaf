import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/section_title.dart';

class PhotoTimelineScreen extends StatefulWidget {
  final String itemId;

  const PhotoTimelineScreen({super.key, required this.itemId});

  @override
  State<PhotoTimelineScreen> createState() => _PhotoTimelineScreenState();
}

class _PhotoTimelineScreenState extends State<PhotoTimelineScreen> {
  // Up to two photo ids picked for the "Then vs now" comparison.
  final List<String> _selected = [];

  PhotoEntry? _photo(String id) {
    for (final p in samplePhotos) {
      if (p.id == id) return p;
    }
    return null;
  }

  void _toggle(String id) {
    setState(() {
      if (_selected.contains(id)) {
        _selected.remove(id);
      } else {
        if (_selected.length == 2) _selected.removeAt(0);
        _selected.add(id);
      }
    });
  }

  // Full-screen viewer is a dialog, not a screen.
  void _openViewer(PhotoEntry photo) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.image_outlined,
                        size: 96, color: Colors.white54),
                    const SizedBox(height: 12),
                    Text(
                      photo.label,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = findItem(widget.itemId) ?? sampleItems.first;

    // Order the two picked photos by their position in the timeline
    // (later in the list = older).
    final picked = _selected.map(_photo).whereType<PhotoEntry>().toList()
      ..sort((a, b) => samplePhotos.indexOf(b) - samplePhotos.indexOf(a));

    final months = <String>[];
    for (final p in samplePhotos) {
      if (!months.contains(p.month)) months.add(p.month);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Photos - ${item.name}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const SectionTitle(title: 'Then vs now'),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: _compareBox(
                  picked.isNotEmpty ? picked.first.label : 'Then',
                  picked.isNotEmpty,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _compareBox(
                  picked.length == 2 ? picked.last.label : 'Now',
                  picked.length == 2,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            'Tap any two photos to compare. Long-press to view full screen.',
            style: TextStyle(color: AppColors.secondaryText, fontSize: 12),
          ),

          const SizedBox(height: 20),

          for (final month in months) ...[
            SectionTitle(title: month),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: samplePhotos
                  .where((p) => p.month == month)
                  .map(_photoTile)
                  .toList(),
            ),
            const SizedBox(height: 16),
          ],

          const SizedBox(height: 70),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          // Camera is added later.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Camera will be added later')),
          );
        },
        child: const Icon(Icons.camera_alt_outlined),
      ),
    );
  }

  Widget _compareBox(String label, bool filled) {
    return Column(
      children: [
        Container(
          height: 130,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.lightSurface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(
            Icons.image_outlined,
            size: 40,
            color: filled ? AppColors.primary : AppColors.secondaryText,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _photoTile(PhotoEntry p) {
    final selected = _selected.contains(p.id);

    return InkWell(
      onTap: () => _toggle(p.id),
      onLongPress: () => _openViewer(p),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            const Center(
              child: Icon(
                Icons.image_outlined,
                color: AppColors.secondaryText,
              ),
            ),
            Positioned(
              left: 6,
              bottom: 4,
              child: Text(
                p.label,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            if (selected)
              const Positioned(
                top: 4,
                right: 4,
                child: Icon(
                  Icons.check_circle,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
