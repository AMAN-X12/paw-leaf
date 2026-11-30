import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _searchController = TextEditingController();

  SpeciesCategory selectedCategory = SpeciesCategory.plant;
  String query = '';

  // Set from the connectivity check once the REST API + cache are added.
  final bool showOfflineBanner = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = sampleSpecies.where((s) {
      if (s.category != selectedCategory) return false;
      final q = query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return s.name.toLowerCase().contains(q) ||
          s.commonName.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Discover')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: 'Search plant or breed...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => query = '');
                      },
                    ),
            ),
          ),

          const SizedBox(height: 12),

          // Category chips
          Row(
            children: [
              _chip('Plants', SpeciesCategory.plant),
              _chip('Dogs', SpeciesCategory.dog),
              _chip('Cats', SpeciesCategory.cat),
            ],
          ),

          if (showOfflineBanner) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                children: [
                  Icon(Icons.cloud_off, size: 18),
                  SizedBox(width: 8),
                  Text('Offline - showing saved results'),
                ],
              ),
            ),
          ],

          const SizedBox(height: 12),

          if (results.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 60),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off,
                    size: 48,
                    color: AppColors.secondaryText,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No results found',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ],
              ),
            )
          else ...[
            ...results.map(
              (s) => Card(
                child: ListTile(
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      s.category == SpeciesCategory.plant
                          ? Icons.eco
                          : Icons.pets,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  title: Text(
                    s.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(s.commonName),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/discover/${s.id}'),
                ),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No more results')),
                  );
                },
                child: const Text(
                  'Load more',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ),
          ],

          const SizedBox(height: 12),

          const Center(
            child: Text(
              'Data from Trefle, TheDogAPI, TheCatAPI',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _chip(String label, SpeciesCategory category) {
    final selected = selectedCategory == category;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: AppColors.primary,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColors.primary,
        ),
        side: const BorderSide(color: AppColors.border),
        onSelected: (_) => setState(() => selectedCategory = category),
      ),
    );
  }
}
