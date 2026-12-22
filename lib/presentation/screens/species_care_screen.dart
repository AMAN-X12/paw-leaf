import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/primary_button.dart';

class SpeciesCareScreen extends StatelessWidget {
  final String speciesId;

  const SpeciesCareScreen({super.key, required this.speciesId});

  @override
  Widget build(BuildContext context) {
    final species = findSpecies(speciesId);
    final isPlant = species?.category == SpeciesCategory.plant;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Back', 
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Species care'),
      ),
      body: species == null
          ? const Center(
              child: Text(
                'Species not found',
                style: TextStyle(color: AppColors.secondaryText),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                // Species photo
                Container(
                  height: 170,
                  decoration: BoxDecoration(
                    color: AppColors.lightSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Center(
                    child: Icon(
                      isPlant ? Icons.eco : Icons.pets,
                      size: 65,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  species.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  species.commonName,
                  style: const TextStyle(color: AppColors.secondaryText),
                ),

                const SizedBox(height: 16),

                // Light / Water / Temperature / Humidity (or breed facts)
                Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < species.facts.length; i++) ...[
                        ListTile(
                          dense: true,
                          title: Text(
                            species.facts[i].key,
                            style: const TextStyle(
                              color: AppColors.secondaryText,
                            ),
                          ),
                          trailing: Text(
                            species.facts[i].value,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (i != species.facts.length - 1)
                          const Divider(height: 1),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Care tips',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                for (final tip in species.tips)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 6, right: 10),
                          child: Icon(Icons.circle, size: 6),
                        ),
                        Expanded(child: Text(tip)),
                      ],
                    ),
                  ),

                const SizedBox(height: 16),

                // Non-medical disclaimer (required by the brief)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          isPlant
                              ? 'General care info only. Not expert advice.'
                              : 'General care info only. Not veterinary or expert advice.',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                PrimaryButton(
                  label: 'Add to my care',
                  onPressed: () {
                    context.push(
                      '/items/new',
                      extra: <String, String>{
                        'type': isPlant ? 'Plant' : 'Pet',
                        'species': species.name,
                      },
                    );
                  },
                ),

                const SizedBox(height: 12),
              ],
            ),
    );
  }
}
