// Static content: species care facts and the demo pets/plants that
// are copied into the database the first time the app starts.
import '../domain/entities.dart';

export '../domain/entities.dart';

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
  // Dog breeds that come from the REST API have ids like "dog-golden retriever"
  if (id != null && id.startsWith('dog-')) {
    return breedToSpecies(id.substring(4));
  }
  return null;
}

// Turns a breed name from the API into a Species the screens can show.
Species breedToSpecies(String breed) {
  final title = breed
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');
  return Species(
    id: 'dog-$breed',
    name: title,
    commonName: 'Dog breed',
    category: SpeciesCategory.dog,
    facts: const [
      MapEntry('Walks', 'Daily'),
      MapEntry('Feeding', 'Twice a day'),
      MapEntry('Grooming', 'Weekly brushing'),
      MapEntry('Vet check', 'Once a year'),
    ],
    tips: const [
      'Fresh water must always be available',
      'Daily exercise keeps your dog healthy',
      'Keep vaccinations up to date',
    ],
  );
}
