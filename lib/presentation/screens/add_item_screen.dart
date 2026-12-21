
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/theme.dart';
import '../providers/providers.dart';
import '../../data/sample_data.dart';

class AddItemScreen extends ConsumerStatefulWidget {
  final String? itemId;
  final Map<String, String>? prefill;

  const AddItemScreen({super.key, this.itemId, this.prefill});

  @override
  ConsumerState<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends ConsumerState<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _speciesController = TextEditingController();
  final _roomController = TextEditingController();
  final _notesController = TextEditingController();

  String selectedType = 'Pet';
  DateTime? selectedDate;
  bool suggestReminders = true;
  Uint8List? _photoBytes; // picked photo (saved to the photo timeline on Save)

  bool get _isEditing => widget.itemId != null;

  @override
  void initState() {
    super.initState();

    if (widget.itemId != null) {
      final items = ref.read(careItemsProvider).value ?? sampleItems;

      for (final item in items) {
        if (item.id == widget.itemId) {
          _nameController.text = item.name;
          _speciesController.text = item.speciesName.split(' - ').last;
          selectedType = item.type == IconType.pet ? 'Pet' : 'Plant';
          _notesController.text = item.description;
        }
      }
    }

    if (widget.prefill != null) {
      selectedType = widget.prefill!['type'] ?? selectedType;
      _speciesController.text = widget.prefill!['species'] ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    _roomController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  void _say(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Week 13 pattern: await, null = cancelled (not an error), catch = real problem.
  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final XFile? file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1280, // smaller picture = smaller database
        imageQuality: 70,
      );
      if (file == null) {
        _say('You cancelled');
        return;
      }
      final data = await file.readAsBytes(); // works on phone and web
      setState(() => _photoBytes = data);
    } catch (e) {
      _say('Failed: $e');
    }
  }

  void _choosePhotoSource() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Take a photo'),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _pickPhoto(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () {
                Navigator.of(sheetContext).pop();
                _pickPhoto(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveItem() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final items = ref.read(careItemsProvider).value ?? sampleItems;
    CareItem? oldItem;

    if (_isEditing) {
      for (final item in items) {
        if (item.id == widget.itemId) {
          oldItem = item;
        }
      }
    }

    final type = selectedType == 'Pet' ? IconType.pet : IconType.plant;

    final species = _speciesController.text.trim();

    final newItem = CareItem(
      id: oldItem?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      description: _notesController.text.trim().isEmpty
          ? 'Added to care'
          : _notesController.text.trim(),
      type: type,
      speciesName: '$selectedType - $species',
      speciesId: oldItem?.speciesId ??
          species.toLowerCase().replaceAll(' ', '-'),
      since: oldItem?.since ??
          (selectedDate == null
              ? 'Recently added'
              : 'Added on ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
    );

    try {
      final repository = ref.read(careItemsRepositoryProvider);
      if (_isEditing) {
        await repository.update(newItem);
      } else {
        await repository.add(newItem);
      }
      // The photo becomes the first picture in this item's photo timeline.
      if (_photoBytes != null) {
        await ref.read(savePhotoProvider)(newItem.id, _photoBytes!);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved')),
      );
      context.pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit pet or plant' : 'Add pet or plant'),
        leading: IconButton(tooltip: 'Back', 
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Pet', label: Text('Pet')),
                ButtonSegment(value: 'Plant', label: Text('Plant')),
              ],
              selected: {selectedType},
              onSelectionChanged: (value) {
                setState(() {
                  selectedType = value.first;
                });
              },
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: _choosePhotoSource,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.lightSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: _photoBytes != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: Image.memory(
                          _photoBytes!,
                          fit: BoxFit.cover,
                          semanticLabel: 'Chosen photo',
                        ),
                      )
                    : const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined, size: 42),
                          SizedBox(height: 8),
                          Text('Take photo / choose from gallery'),
                          Text(
                            'Tap to add. Saved in the photo timeline.',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 20),
            _buildLabel('Name'),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: 'e.g. Monty / Monstera',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildLabel(selectedType == 'Pet' ? 'Species or breed' : 'Species'),
            TextFormField(
              controller: _speciesController,
              decoration: InputDecoration(
                hintText: 'Search species...',
                suffixIcon: IconButton(tooltip: 'Button', 
                  icon: const Icon(Icons.search),
                  onPressed: () => context.go('/discover'),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a species';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildLabel(selectedType == 'Pet' ? 'Birthday' : 'Acquired date'),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                selectedDate == null
                    ? 'dd / mm / yyyy'
                    : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
              ),
            ),
            const SizedBox(height: 16),
            _buildLabel('Room / home'),
            TextFormField(
              controller: _roomController,
              decoration: const InputDecoration(
                hintText: 'e.g. Living room',
              ),
            ),
            const SizedBox(height: 16),
            _buildLabel('Notes (care notes only)'),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Add some notes...',
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: suggestReminders,
              title: const Text('Suggest reminders from species'),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (value) {
                setState(() {
                  suggestReminders = value ?? false;
                });
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _saveItem,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
