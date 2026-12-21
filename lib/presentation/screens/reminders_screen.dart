import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../domain/entities.dart';
import '../providers/providers.dart';
import '../widgets/section_title.dart';

class RemindersScreen extends ConsumerStatefulWidget {
  const RemindersScreen({super.key});

  @override
  ConsumerState<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends ConsumerState<RemindersScreen> {
  bool showDone = false;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(remindersProvider);
    final all = async.value ?? <Reminder>[];
    final now = DateTime.now();
    final visible = all.where((r) => showDone ? r.done : !r.done).toList();

    List<Reminder> inGroup(ReminderGroup g) =>
        visible.where((r) => r.groupAt(now) == g).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Database error')),
        data: (_) => ListView(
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
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        tooltip: 'Add reminder',
        onPressed: () => context.push('/reminders/new'),
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> _section(
    String title,
    List<Reminder> items, {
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

  Widget _reminderCard(Reminder r, {bool overdue = false}) {
    final done = r.done;
    final on = r.enabled;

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
          r.scheduleAt(DateTime.now()),
          style: TextStyle(
            color: overdue ? AppColors.error : AppColors.secondaryText,
          ),
        ),
        trailing: done
            ? const Icon(Icons.check_circle, color: AppColors.secondaryText)
            : overdue
                ? OutlinedButton(
                    onPressed: () {
                      ref.read(setReminderDoneProvider)(r, true);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${r.title} marked done')),
                      );
                    },
                    child: const Text('Done'),
                  )
                : Switch(
                    value: on,
                    activeThumbColor: AppColors.primary,
                    onChanged: (value) => ref
                        .read(remindersRepositoryProvider)
                        .update(r.copyWith(enabled: value)),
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
