import 'dart:typed_data';

// Plain Dart classes: no Flutter, Drift or Firebase in here.

enum IconType { pet, plant }

class CareItem {
  final String id;
  final String name;
  final String description;
  final IconType type;
  final String speciesName; // e.g. "Dog - Labrador"
  final String speciesId; // id used by the Species Care Tips screen
  final String since; // e.g. "3 years | With you since Mar 2023"

  const CareItem({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.speciesName,
    required this.speciesId,
    required this.since,
  });
}

// Finds an item by id. Falls back to the first one so screens never crash.
CareItem? itemByIdOrNull(List<CareItem> items, String id) {
  for (final item in items) {
    if (item.id == id) return item;
  }
  return null;
}

enum ReminderGroup { overdue, today, tomorrow, later }

class Reminder {
  final String id;
  final String title;
  final String itemId; // the pet / plant it belongs to
  final String forName;
  final String type; // Water, Feed, Vet visit, Other
  final String repeat; // Does not repeat, Daily, ...
  final DateTime dueAt;
  final bool done;
  final bool enabled;

  const Reminder({
    required this.id,
    required this.title,
    required this.itemId,
    required this.forName,
    required this.type,
    required this.repeat,
    required this.dueAt,
    this.done = false,
    this.enabled = true,
  });

  Reminder copyWith({bool? done, bool? enabled}) => Reminder(
        id: id,
        title: title,
        itemId: itemId,
        forName: forName,
        type: type,
        repeat: repeat,
        dueAt: dueAt,
        done: done ?? this.done,
        enabled: enabled ?? this.enabled,
      );

  // Business rule: which group does this reminder belong to right now?
  ReminderGroup groupAt(DateTime now) {
    if (dueAt.isBefore(now)) return ReminderGroup.overdue;
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(dueAt.year, dueAt.month, dueAt.day);
    final days = dueDay.difference(today).inDays;
    if (days <= 0) return ReminderGroup.today;
    if (days == 1) return ReminderGroup.tomorrow;
    return ReminderGroup.later;
  }

  String get time =>
      '${dueAt.hour}:${dueAt.minute.toString().padLeft(2, '0')}';

  String get dateText => '${dueAt.day}/${dueAt.month}/${dueAt.year}';

  String scheduleAt(DateTime now) {
    if (groupAt(now) == ReminderGroup.overdue && !done) {
      return 'Was due $dateText $time';
    }
    if (repeat != 'Does not repeat') return '$repeat | $time';
    return '$dateText $time';
  }
}

class CareEntry {
  final String title;
  final String time;
  final String day; // Today, Yesterday, or a date
  final String category; // Water, Feed, Other
  final bool isNote;

  const CareEntry({
    required this.title,
    required this.time,
    required this.day,
    required this.category,
    this.isNote = false,
  });
}

class PhotoEntry {
  final String id;
  final String itemId;
  final String label; // "12 Nov"
  final String month; // "November 2026"
  final DateTime takenAt;
  final Uint8List bytes; // the picture itself

  const PhotoEntry({
    required this.id,
    required this.itemId,
    required this.label,
    required this.month,
    required this.takenAt,
    required this.bytes,
  });
}
