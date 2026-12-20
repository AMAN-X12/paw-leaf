import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../providers/providers.dart';
import '../../domain/entities.dart';
import '../widgets/section_title.dart';

class PhotoTimelineScreen extends ConsumerStatefulWidget {
  final String itemId;

  const PhotoTimelineScreen({super.key, required this.itemId});

  @override
  ConsumerState<PhotoTimelineScreen> createState() =>
      _PhotoTimelineScreenState();
}

class _PhotoTimelineScreenState extends ConsumerState<PhotoTimelineScreen> {
  // Up to two photo ids picked for the "Then vs now" comparison.
  final List<String> _selected = [];

  // Hardware feature 1: camera (image_picker). On Edge it opens a file chooser.
  // The picture is saved in the Drift database, so it is still here after a restart.
  Future<void> _takePhoto() async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: 1280, // smaller picture = smaller database
        imageQuality: 70,
      );
      if (file == null) {
        _say('You cancelled');
        return;
      }
      final data = await file.readAsBytes(); // works on phone and web
      await ref.read(savePhotoProvider)(widget.itemId, data);
      _say('Photo saved');
    } catch (e) {
      _say('Camera not available: $e');
    }
  }

  void _say(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  PhotoEntry? _photo(List<PhotoEntry> photos, String id) {
    for (final p in photos) {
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
                    Flexible(
                      child: Image.memory(photo.bytes,
                          semanticLabel: 'Photo from ${photo.label}'),
                    ),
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
                child: IconButton(tooltip: 'Clear', 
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
    final items = ref.watch(careItemsProvider).value ?? <CareItem>[];
    final item = itemById(items, widget.itemId);
    final photos =
        ref.watch(photosProvider(widget.itemId)).value ?? <PhotoEntry>[];

    // Order the two picked photos by their position in the timeline
    // (later in the list = older).
    final picked = _selected
        .map((id) => _photo(photos, id))
        .whereType<PhotoEntry>()
        .toList()
      ..sort((a, b) => photos.indexOf(b) - photos.indexOf(a));

    final months = <String>[];
    for (final p in photos) {
      if (!months.contains(p.month)) months.add(p.month);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Back', 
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
                  picked.isNotEmpty ? picked.first : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _compareBox(
                  picked.length == 2 ? picked.last.label : 'Now',
                  picked.length == 2 ? picked.last : null,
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

          if (photos.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(
                child: Text(
                  'No photos yet. Tap the camera button.',
                  style: TextStyle(color: AppColors.secondaryText),
                ),
              ),
            ),

          for (final month in months) ...[
            SectionTitle(title: month),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: photos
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
        tooltip: 'Take a photo',
        onPressed: _takePhoto,
        child: const Icon(Icons.camera_alt_outlined),
      ),
    );
  }

  Widget _compareBox(String label, PhotoEntry? photo) {
    final filled = photo != null;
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
          child: filled
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Image.memory(photo.bytes,
                      fit: BoxFit.cover, semanticLabel: 'Photo from $label'),
                )
              : const Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: AppColors.secondaryText,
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
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.memory(p.bytes,
                    fit: BoxFit.cover, semanticLabel: 'Photo from ${p.label}'),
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
