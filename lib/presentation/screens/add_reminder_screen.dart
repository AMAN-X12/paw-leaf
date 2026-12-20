import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../domain/entities.dart';
import '../providers/providers.dart';
import '../widgets/primary_button.dart';

class AddReminderScreen extends ConsumerStatefulWidget {
  /// Set when editing an existing reminder (/reminders/:id).
  final String? reminderId;

  /// Optional pre-selected pet / plant (from the Detail screen).
  final String? itemId;

  const AddReminderScreen({super.key, this.reminderId, this.itemId});

  @override
  ConsumerState<AddReminderScreen> createState() =>
      _AddReminderScreenState();
}

class _AddReminderScreenState extends ConsumerState<AddReminderScreen> {
  static const _types = ['Water', 'Feed', 'Vet visit', 'Other'];
  static const _repeats = [
    'Does not repeat',
    'Daily',
    'Every 7 days',
    'Monthly',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  String? selectedItemId;
  String selectedType = 'Water';
  String selectedRepeat = 'Every 7 days';
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 0);
  bool notifyMe = true;

  bool get _isEditing => widget.reminderId != null;

  @override
  void initState() {
    super.initState();
    selectedItemId = widget.itemId;

    // Editing: load the saved reminder into the form.
    if (widget.reminderId != null) {
      final all = ref.read(remindersProvider).value ?? <Reminder>[];
      for (final r in all) {
        if (r.id == widget.reminderId) {
          _titleController.text = r.title;
          selectedType = r.type;
          selectedRepeat = r.repeat;
          selectedItemId = r.itemId;
          selectedDate = r.dueAt;
          selectedTime = TimeOfDay.fromDateTime(r.dueAt);
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (time != null) setState(() => selectedTime = time);
  }

  // Permission rationale dialog. The real permission request comes later.
  Future<void> _onNotifyChanged(bool value) async {
    if (!value) {
      setState(() => notifyMe = false);
      return;
    }

    final allow = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Get reminders on time?'),
        content: const Text(
          'We use notifications only for your care reminders. '
          'You can change this later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not now'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Allow'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    setState(() => notifyMe = allow ?? false);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final items = ref.read(careItemsProvider).value ?? <CareItem>[];
    final owner = itemById(items, selectedItemId ?? '');
    if (owner.id.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add a pet or plant first')),
      );
      return;
    }

    final due = DateTime(selectedDate.year, selectedDate.month,
        selectedDate.day, selectedTime.hour, selectedTime.minute);
    final title = _titleController.text.trim();

    try {
      if (_isEditing) {
        await ref.read(remindersRepositoryProvider).update(Reminder(
              id: widget.reminderId!,
              title: title,
              itemId: owner.id,
              forName: owner.name,
              type: selectedType,
              repeat: selectedRepeat,
              dueAt: due,
              enabled: notifyMe,
            ));
      } else {
        await ref.read(addReminderProvider)(Reminder(
          id: 'r${DateTime.now().microsecondsSinceEpoch}',
          title: title,
          itemId: owner.id,
          forName: owner.name,
          type: selectedType,
          repeat: selectedRepeat,
          dueAt: due,
          enabled: notifyMe,
        ));
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title saved')),
      );
      context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save: $e')),
      );
    }
  }

  Future<void> _confirmDelete() async {
    final delete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete reminder?'),
        content: const Text('This reminder will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (delete == true) {
      await ref.read(remindersRepositoryProvider).remove(widget.reminderId!);
      if (mounted) context.pop();
    }
  }

  String _dateText(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} / '
      '${d.month.toString().padLeft(2, '0')} / ${d.year}';

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(careItemsProvider).value ?? <CareItem>[];
    if (items.isNotEmpty && itemByIdOrNull(items, selectedItemId ?? '') == null) {
      selectedItemId = items.first.id;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Back', 
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(_isEditing ? 'Edit reminder' : 'New reminder'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _label('For'),
            DropdownButtonFormField<String>(
              value: selectedItemId,
              items: items
                  .map(
                    (i) => DropdownMenuItem(
                      value: i.id,
                      child: Text(
                        '${i.name} (${i.type == IconType.pet ? 'Pet' : 'Plant'})',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => selectedItemId = value),
            ),

            const SizedBox(height: 16),

            _label('Type'),
            Wrap(
              spacing: 8,
              children: _types.map((type) {
                final selected = selectedType == type;
                return ChoiceChip(
                  label: Text(type),
                  selected: selected,
                  showCheckmark: false,
                  selectedColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.primary,
                  ),
                  side: const BorderSide(color: AppColors.border),
                  onSelected: (_) => setState(() => selectedType = type),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            _label('Title'),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'e.g. Water Monstera',
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Please enter a title'
                  : null,
            ),

            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Date'),
                      OutlinedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.calendar_today, size: 18),
                        label: Text(_dateText(selectedDate)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Time'),
                      OutlinedButton.icon(
                        onPressed: _pickTime,
                        icon: const Icon(Icons.access_time, size: 18),
                        label: Text(selectedTime.format(context)),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _label('Repeat'),
            DropdownButtonFormField<String>(
              value: selectedRepeat,
              items: _repeats
                  .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => selectedRepeat = value);
              },
            ),

            const SizedBox(height: 12),

            Card(
              child: SwitchListTile(
                value: notifyMe,
                activeThumbColor: AppColors.primary,
                title: const Text('Notify me'),
                subtitle: const Text(
                  'Permission is asked the first time this is on. '
                  'If denied, the reminder is still saved and shown in the app.',
                  style: TextStyle(fontSize: 12),
                ),
                onChanged: _onNotifyChanged,
              ),
            ),

            const SizedBox(height: 24),

            PrimaryButton(label: 'Save reminder', onPressed: _save),

            if (_isEditing) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _confirmDelete,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Delete reminder'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
