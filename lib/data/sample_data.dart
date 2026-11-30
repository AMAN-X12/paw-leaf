// Temporary sample data for the UI-only version of PawLeaf.
// Firebase / REST API data replaces this later.

enum IconType { pet, plant }

class CareTask {
  final String title;
  final String time;
  final bool isDone;

  const CareTask({
    required this.title,
    required this.time,
    this.isDone = false,
  });
}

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

enum ReminderGroup { overdue, today, tomorrow, later }

class ReminderItem {
  final String id;
  final String title;
  final String forName; // name of the pet / plant
  final String schedule; // "Daily | 8:00"
  final ReminderGroup group;
  final bool isDone;
  final bool enabled;
  final String type; // Water, Feed, Vet visit, Other

  const ReminderItem({
    required this.id,
    required this.title,
    required this.forName,
    required this.schedule,
    required this.group,
    required this.type,
    this.isDone = false,
    this.enabled = true,
  });
}

class CareEntry {
  final String title;
  final String time;
  final String day; // Today, Yesterday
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
  final String label; // "12 Nov"
  final String month; // "November 2026"

  const PhotoEntry({
    required this.id,
    required this.label,
    required this.month,
  });
}

enum SpeciesCategory { plant, dog, cat }

class Species {
  final String id;
  final String name;
  final String commonName;
  final SpeciesCategory category;
  final List<MapEntry<String, String>> facts;
  final List<String> tips;

  const Species({
    required this.id,
    required this.name,
    required this.commonName,
    required this.category,
    required this.facts,
    required this.tips,
  });
}

const List<CareTask> sampleTasks = [
  CareTask(title: 'Water Monstera', time: '9:00'),
  CareTask(title: 'Feed Monty', time: '8:00', isDone: true),
];

const List<CareItem> sampleItems = [
  CareItem(
    id: '1',
    name: 'Monty',
    description: 'Next: Feed, 8:00',
    type: IconType.pet,
    speciesName: 'Dog - Labrador',
    speciesId: 'labrador',
    since: '3 years | With you since Mar 2023',
  ),
  CareItem(
    id: '2',
    name: 'Monstera',
    description: 'Next: Water, 2d',
    type: IconType.plant,
    speciesName: 'Plant - Monstera deliciosa',
    speciesId: 'monstera',
    since: '1 year | With you since Jan 2026',
  ),
  CareItem(
    id: '3',
    name: 'Fern',
    description: 'Overdue: Water',
    type: IconType.plant,
    speciesName: 'Plant - Boston fern',
    speciesId: 'fern',
    since: '8 months | With you since Mar 2026',
  ),
  CareItem(
    id: '4',
    name: 'Luna',
    description: 'Vet visit, 12 Dec',
    type: IconType.pet,
    speciesName: 'Cat - Siamese',
    speciesId: 'siamese',
    since: '2 years | With you since Aug 2024',
  ),
];

CareItem? findItem(String? id) {
  for (final item in sampleItems) {
    if (item.id == id) return item;
  }
  return null;
}

const List<ReminderItem> sampleReminders = [
  ReminderItem(
    id: '1',
    title: 'Water Fern',
    forName: 'Fern',
    schedule: 'Was due yesterday 9:00',
    group: ReminderGroup.overdue,
    type: 'Water',
  ),
  ReminderItem(
    id: '2',
    title: 'Feed Monty',
    forName: 'Monty',
    schedule: 'Daily | 8:00',
    group: ReminderGroup.today,
    type: 'Feed',
  ),
  ReminderItem(
    id: '3',
    title: 'Water Monstera',
    forName: 'Monstera',
    schedule: 'Every 7 days | 9:00',
    group: ReminderGroup.today,
    type: 'Water',
  ),
  ReminderItem(
    id: '4',
    title: 'Fertilize Fern',
    forName: 'Fern',
    schedule: 'Monthly | 18:00',
    group: ReminderGroup.tomorrow,
    type: 'Other',
  ),
  ReminderItem(
    id: '5',
    title: 'Vet visit - Luna',
    forName: 'Luna',
    schedule: '12 Dec | 10:30',
    group: ReminderGroup.later,
    type: 'Vet visit',
  ),
  ReminderItem(
    id: '6',
    title: 'Groom Monty',
    forName: 'Monty',
    schedule: 'Done yesterday 17:30',
    group: ReminderGroup.today,
    type: 'Other',
    isDone: true,
  ),
];

ReminderItem? findReminder(String? id) {
  for (final r in sampleReminders) {
    if (r.id == id) return r;
  }
  return null;
}

const List<CareEntry> sampleCareEntries = [
  CareEntry(
    title: 'Fed - 1 cup',
    time: '8:02',
    day: 'Today',
    category: 'Feed',
  ),
  CareEntry(
    title: 'Walk, 30 min',
    time: '7:10',
    day: 'Today',
    category: 'Other',
    isNote: true,
  ),
  CareEntry(
    title: 'Water refill',
    time: '6:50',
    day: 'Today',
    category: 'Water',
  ),
  CareEntry(
    title: 'Fed',
    time: '18:00',
    day: 'Yesterday',
    category: 'Feed',
  ),
  CareEntry(
    title: 'Groomed - brush',
    time: '17:30',
    day: 'Yesterday',
    category: 'Other',
    isNote: true,
  ),
];

const List<PhotoEntry> samplePhotos = [
  PhotoEntry(id: 'p12', label: '12 Nov', month: 'November 2026'),
  PhotoEntry(id: 'p11', label: '11 Nov', month: 'November 2026'),
  PhotoEntry(id: 'p10', label: '10 Nov', month: 'November 2026'),
  PhotoEntry(id: 'p9', label: '9 Nov', month: 'November 2026'),
  PhotoEntry(id: 'p8', label: '8 Nov', month: 'November 2026'),
  PhotoEntry(id: 'p7', label: '7 Nov', month: 'November 2026'),
  PhotoEntry(id: 'o20', label: '20 Oct', month: 'October 2026'),
  PhotoEntry(id: 'o14', label: '14 Oct', month: 'October 2026'),
  PhotoEntry(id: 'o3', label: '3 Oct', month: 'October 2026'),
  PhotoEntry(id: 'm23', label: 'Mar 2023', month: 'March 2023'),
];

const List<Species> sampleSpecies = [
  Species(
    id: 'monstera',
    name: 'Monstera deliciosa',
    commonName: 'Swiss cheese plant',
    category: SpeciesCategory.plant,
    facts: [
      MapEntry('Light', 'Bright, indirect'),
      MapEntry('Water', 'Every 7-10 days'),
      MapEntry('Temperature', '18-27 °C'),
      MapEntry('Humidity', 'Medium'),
    ],
    tips: [
      'Water when the top 2 cm of soil is dry',
      'Avoid direct afternoon sun',
      'Wipe leaves to remove dust',
      'Turn the pot now and then',
    ],
  ),
  Species(
    id: 'ficus',
    name: 'Ficus lyrata',
    commonName: 'Fiddle-leaf fig',
    category: SpeciesCategory.plant,
    facts: [
      MapEntry('Light', 'Bright, indirect'),
      MapEntry('Water', 'Every 7 days'),
      MapEntry('Temperature', '16-26 °C'),
      MapEntry('Humidity', 'Medium to high'),
    ],
    tips: [
      'Keep away from cold drafts',
      'Water when the top 3 cm of soil is dry',
      'Avoid moving the plant too often',
    ],
  ),
  Species(
    id: 'aloe',
    name: 'Aloe vera',
    commonName: 'Aloe',
    category: SpeciesCategory.plant,
    facts: [
      MapEntry('Light', 'Bright, some direct sun'),
      MapEntry('Water', 'Every 2-3 weeks'),
      MapEntry('Temperature', '15-30 °C'),
      MapEntry('Humidity', 'Low'),
    ],
    tips: [
      'Let the soil dry out fully between waterings',
      'Use a pot with drainage holes',
      'Use sandy, fast-draining soil',
    ],
  ),
  Species(
    id: 'pothos',
    name: 'Epipremnum aureum',
    commonName: 'Pothos',
    category: SpeciesCategory.plant,
    facts: [
      MapEntry('Light', 'Low to bright, indirect'),
      MapEntry('Water', 'Every 7-10 days'),
      MapEntry('Temperature', '15-30 °C'),
      MapEntry('Humidity', 'Low to medium'),
    ],
    tips: [
      'Trim long vines to keep it bushy',
      'Yellow leaves often mean too much water',
      'Easy to grow from cuttings in water',
    ],
  ),
  Species(
    id: 'fern',
    name: 'Nephrolepis exaltata',
    commonName: 'Boston fern',
    category: SpeciesCategory.plant,
    facts: [
      MapEntry('Light', 'Medium, indirect'),
      MapEntry('Water', 'Keep soil lightly moist'),
      MapEntry('Temperature', '16-24 °C'),
      MapEntry('Humidity', 'High'),
    ],
    tips: [
      'Mist the leaves or use a pebble tray',
      'Never let the soil dry out completely',
      'Remove brown fronds at the base',
    ],
  ),
  Species(
    id: 'labrador',
    name: 'Labrador Retriever',
    commonName: 'Dog breed',
    category: SpeciesCategory.dog,
    facts: [
      MapEntry('Size', 'Large'),
      MapEntry('Life span', '10-12 years'),
      MapEntry('Temperament', 'Friendly, active'),
      MapEntry('Exercise', 'High'),
    ],
    tips: [
      'Needs daily walks and play time',
      'Brush the coat weekly',
      'Measure meals to avoid overfeeding',
    ],
  ),
  Species(
    id: 'golden',
    name: 'Golden Retriever',
    commonName: 'Dog breed',
    category: SpeciesCategory.dog,
    facts: [
      MapEntry('Size', 'Large'),
      MapEntry('Life span', '10-12 years'),
      MapEntry('Temperament', 'Gentle, loyal'),
      MapEntry('Exercise', 'High'),
    ],
    tips: [
      'Brush often, the coat sheds a lot',
      'Needs daily exercise and mental games',
      'Keep a regular feeding routine',
    ],
  ),
  Species(
    id: 'siamese',
    name: 'Siamese',
    commonName: 'Cat breed',
    category: SpeciesCategory.cat,
    facts: [
      MapEntry('Size', 'Medium'),
      MapEntry('Life span', '12-15 years'),
      MapEntry('Temperament', 'Vocal, social'),
      MapEntry('Exercise', 'Medium to high'),
    ],
    tips: [
      'Provide toys and climbing spaces',
      'Keep fresh water available at all times',
      'Spend daily play time together',
    ],
  ),
  Species(
    id: 'persian',
    name: 'Persian',
    commonName: 'Cat breed',
    category: SpeciesCategory.cat,
    facts: [
      MapEntry('Size', 'Medium'),
      MapEntry('Life span', '12-17 years'),
      MapEntry('Temperament', 'Calm, quiet'),
      MapEntry('Exercise', 'Low'),
    ],
    tips: [
      'Brush the long coat every day',
      'Wipe the face gently to keep it clean',
      'Keep the litter box tidy',
    ],
  ),
];

Species? findSpecies(String? id) {
  for (final s in sampleSpecies) {
    if (s.id == id) return s;
  }
  return null;
}
