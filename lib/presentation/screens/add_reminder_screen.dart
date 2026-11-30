import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/primary_button.dart';

class AddReminderScreen extends StatefulWidget {
  /// Set when editing an existing reminder (/reminders/:id).
  final String? reminderId;

  /// Optional pre-selected pet / plant (from the Detail screen).
  final String? itemId;

  const AddReminderScreen({super.key, this.reminderId, this.itemId});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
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
    selectedItemId = widget.itemId ?? sampleItems.first.id;

    final existing = findReminder(widget.reminderId);
    if (existing != null) {
      _titleController.text = existing.title;
      selectedType = existing.type;
      final owner = sampleItems.where((i) => i.name == existing.forName);
      if (owner.isNotEmpty) selectedItemId = owner.first.id;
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

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${_titleController.text} saved')),
    );
    context.pop();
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

    if (delete == true && mounted) context.pop();
  }

  String _dateText(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} / '
      '${d.month.toString().padLeft(2, '0')} / ${d.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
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
              items: sampleItems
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
                activeColor: AppColors.primary,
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
