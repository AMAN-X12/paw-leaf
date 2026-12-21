import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../providers/providers.dart';
import '../../data/biometric_service.dart';
import '../../data/sample_data.dart';
import '../widgets/section_title.dart';

class CareLogScreen extends ConsumerStatefulWidget {
  final String itemId;

  const CareLogScreen({super.key, required this.itemId});

  @override
  ConsumerState<CareLogScreen> createState() => _CareLogScreenState();
}

class _CareLogScreenState extends ConsumerState<CareLogScreen> {
  String selectedFilter = 'All';
  bool _unlocked = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_unlock);
  }

  // If the lock is on (Settings), the fingerprint opens the Care log.
  Future<void> _unlock() async {
    if (!ref.read(careLogLockProvider)) {
      setState(() => _unlocked = true);
      return;
    }
    final ok = await BiometricService().confirm('Unlock the care log');
    if (!mounted) return;
    if (ok) {
      setState(() => _unlocked = true);
    } else {
      _say('Not recognised');
    }
  }

  void _say(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Entries are saved in Firestore (see care_log_repository.dart).
  Future<void> _addEntry(String title, String category,
      {bool isNote = false}) async {
    try {
      await ref
          .read(addCareLogEntryProvider)
          .call(widget.itemId, title, category, isNote: isNote);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title logged')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save: $e')),
      );
    }
  }

  Future<void> _addNote() async {
    final text = await showDialog<String>(
      context: context,
      builder: (_) => const _NoteDialog(),
    );
    if (text != null && text.isNotEmpty) {
      await _addEntry(text, 'Other', isNote: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_unlocked) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          title: const Text('Care log'),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 56),
              const SizedBox(height: 12),
              const Text('The care log is locked'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _unlock, child: const Text('Unlock')),
            ],
          ),
        ),
      );
    }

    final items = ref.watch(careItemsProvider).value ?? sampleItems;
    final item = itemById(items, widget.itemId);
    final entries =
        ref.watch(careLogProvider(widget.itemId)).value ?? <CareEntry>[];

    final filtered = entries.where((e) {
      if (selectedFilter == 'All') return true;
      return e.category == selectedFilter;
    }).toList();

    final days = <String>[];
    for (final e in filtered) {
      if (!days.contains(e.day)) days.add(e.day);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Back', 
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Care log - ${item.name}'),
      ),
      body: ref.watch(careLogProvider(widget.itemId)).when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (_) => ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const SectionTitle(title: 'Log care now'),
          const SizedBox(height: 10),

          // One-tap logging
          Row(
            children: [
              Expanded(
                child: _quickButton(
                  Icons.water_drop_outlined,
                  'Water',
                  () => _addEntry('Water refill', 'Water'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _quickButton(
                  Icons.restaurant,
                  'Feed',
                  () => _addEntry('Fed', 'Feed'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _quickButton(
                  Icons.content_cut,
                  'Groom',
                  () => _addEntry('Groomed', 'Other', isNote: true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _quickButton(
                  Icons.edit_note,
                  'Note',
                  _addNote,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Filters
          Row(
            children: ['All', 'Water', 'Feed', 'Other'].map((filter) {
              final selected = selectedFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.primary,
                  ),
                  side: const BorderSide(color: AppColors.border),
                  onSelected: (_) =>
                      setState(() => selectedFilter = filter),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 60),
              child: Center(
                child: Text(
                  'No entries yet',
                  style: TextStyle(color: AppColors.secondaryText),
                ),
              ),
            )
          else
            for (final day in days) ...[
              SectionTitle(title: day),
              const SizedBox(height: 6),
              ...filtered.where((e) => e.day == day).map(_entryTile),
              const SizedBox(height: 12),
            ],

          if (filtered.isNotEmpty)
            Center(
              child: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No older entries')),
                  );
                },
                child: const Text(
                  'Load more',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ),
        ],
      ),
      ),
    );
  }

  Widget _quickButton(IconData icon, String label, VoidCallback onTap) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _entryTile(CareEntry e) {
    return Card(
      child: ListTile(
        dense: true,
        title: Text(
          e.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          e.isNote ? 'note' : 'by you',
          style: const TextStyle(color: AppColors.secondaryText),
        ),
        trailing: Text(
          e.time,
          style: const TextStyle(color: AppColors.secondaryText),
        ),
      ),
    );
  }
}

// The dialog owns its text controller, so the controller is disposed only
// after the closing animation has finished.
class _NoteDialog extends StatefulWidget {
  const _NoteDialog();

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a note'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 3,
        maxLength: 80, // same limit as firestore.rules
        decoration: const InputDecoration(hintText: 'e.g. Walk, 30 min'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
