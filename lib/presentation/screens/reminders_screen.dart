import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/section_title.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  bool showDone = false;

  // Local copy of the on/off switches. Scheduling alarms comes later.
  late final Map<String, bool> _enabled = {
    for (final r in sampleReminders) r.id: r.enabled,
  };

  // Reminders marked done from the overdue card.
  final Set<String> _markedDone = {};

  bool _isDone(ReminderItem r) => r.isDone || _markedDone.contains(r.id);

  @override
  Widget build(BuildContext context) {
    final visible = sampleReminders
        .where((r) => showDone ? _isDone(r) : !_isDone(r))
        .toList();

    List<ReminderItem> inGroup(ReminderGroup g) =>
        visible.where((r) => r.group == g).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Upcoming / Done switch
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Upcoming')),
              ButtonSegment(value: true, label: Text('Done')),
            ],
            selected: {showDone},
            onSelectionChanged: (value) {
              setState(() => showDone = value.first);
            },
          ),

          const SizedBox(height: 16),

          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 48,
                    color: AppColors.secondaryText,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No reminders here',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ],
              ),
            )
          else ...[
            if (!showDone)
              ..._section(
                'Overdue',
                inGroup(ReminderGroup.overdue),
                overdue: true,
              ),
            ..._section(
              showDone ? 'Completed' : 'Today',
              showDone ? visible : inGroup(ReminderGroup.today),
            ),
            if (!showDone) ...[
              ..._section('Tomorrow', inGroup(ReminderGroup.tomorrow)),
              ..._section('Later', inGroup(ReminderGroup.later)),
            ],
          ],

          const SizedBox(height: 80),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => context.push('/reminders/new'),
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> _section(
    String title,
    List<ReminderItem> items, {
    bool overdue = false,
  }) {
    if (items.isEmpty) return [];

    return [
      SectionTitle(
        title: overdue ? '$title (${items.length})' : title,
      ),
      const SizedBox(height: 8),
      ...items.map((r) => _reminderCard(r, overdue: overdue)),
      const SizedBox(height: 16),
    ];
  }

  Widget _reminderCard(ReminderItem r, {bool overdue = false}) {
    final done = _isDone(r);
    final on = _enabled[r.id] ?? true;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: overdue ? AppColors.error : AppColors.border,
        ),
      ),
      child: ListTile(
        onTap: () => context.push('/reminders/${r.id}'),
        leading: Icon(_iconFor(r.type)),
        title: Text(
          r.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          r.schedule,
          style: TextStyle(
            color: overdue ? AppColors.error : AppColors.secondaryText,
          ),
        ),
        trailing: done
            ? const Icon(Icons.check_circle, color: AppColors.secondaryText)
            : overdue
                ? OutlinedButton(
                    onPressed: () {
                      setState(() => _markedDone.add(r.id));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${r.title} marked done')),
                      );
                    },
                    child: const Text('Done'),
                  )
                : Switch(
                    value: on,
                    activeColor: AppColors.primary,
                    onChanged: (value) {
                      setState(() => _enabled[r.id] = value);
                    },
                  ),
      ),
    );
  }

  IconData _iconFor(String type) {
    switch (type) {
      case 'Water':
        return Icons.water_drop_outlined;
      case 'Feed':
        return Icons.restaurant;
      case 'Vet visit':
        return Icons.medical_services_outlined;
      default:
        return Icons.notifications_none;
    }
  }
}
