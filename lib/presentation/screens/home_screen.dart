import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../../data/care_items_provider.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_title.dart';

enum HomeViewState { loading, empty, error, data }

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String selectedFilter = 'All';
  String searchText = '';
  HomeViewState viewState = HomeViewState.data;

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(careItemsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Care'),
        actions: [
          IconButton(
            onPressed: () => context.go('/discover'),
            icon: const Icon(Icons.search),
            tooltip: 'Discover',
          ),
          PopupMenuButton<HomeViewState>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) => setState(() => viewState = value),
            itemBuilder: (context) => const [
              PopupMenuItem(value: HomeViewState.loading, child: Text('Preview: Loading')),
              PopupMenuItem(value: HomeViewState.empty, child: Text('Preview: Empty')),
              PopupMenuItem(value: HomeViewState.error, child: Text('Preview: Error')),
              PopupMenuItem(value: HomeViewState.data, child: Text('Preview: With data')),
            ],
          ),
        ],
      ),
      body: itemsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text("Couldn't load your care list: $error"),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => ref.invalidate(careItemsProvider),
              child: const Text('Retry'),
            ),
          ]),
        ),
        data: _buildBody,
      ),
      floatingActionButton: viewState == HomeViewState.data
          ? FloatingActionButton(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              onPressed: () => context.push('/items/new'),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildBody(List<CareItem> items) {
    if (viewState == HomeViewState.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewState == HomeViewState.empty || (viewState == HomeViewState.data && items.isEmpty)) {
      return _buildEmpty();
    }
    if (viewState == HomeViewState.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 56),
            const SizedBox(height: 16),
            const Text("Couldn't load your care list"),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => setState(() => viewState = HomeViewState.data),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    return _buildData(items);
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.pets, size: 56),
            const SizedBox(height: 16),
            const Text('Nothing here yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Add your first pet or plant to start your care diary.', textAlign: TextAlign.center),
            const SizedBox(height: 24),
            PrimaryButton(label: '+ Add pet or plant', onPressed: () => context.push('/items/new')),
            const SizedBox(height: 8),
            TextButton(onPressed: () => context.go('/discover'), child: const Text('Find species in Discover')),
          ],
        ),
      ),
    );
  }

  Widget _buildData(List<CareItem> items) {
    final favorites = ref.watch(favoriteItemsProvider);
    final doneTasks = ref.watch(doneTasksProvider);
    final filteredItems = items.where((item) {
      final matchesType = selectedFilter == 'All' ||
          (selectedFilter == 'Pets' && item.type == IconType.pet) ||
          (selectedFilter == 'Plants' && item.type == IconType.plant) ||
          (selectedFilter == 'Favorites' && favorites.contains(item.id));
      final matchesSearch = item.name.toLowerCase().contains(searchText.toLowerCase()) ||
          item.speciesName.toLowerCase().contains(searchText.toLowerCase());
      return matchesType && matchesSearch;
    }).toList();

    final dueCount = sampleTasks.where((task) => !doneTasks.contains(task.title)).length;
    final width = MediaQuery.of(context).size.width;
    final columns = width >= 700 ? 3 : 2;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search pets and plants',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => searchText = value),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Pets', 'Plants', 'Favorites'].map((filter) {
                  final selected = selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: selected,
                      onSelected: (_) => setState(() => selectedFilter = filter),
                      selectedColor: AppColors.primary,
                      backgroundColor: Colors.white,
                      showCheckmark: false,
                      labelStyle: TextStyle(color: selected ? Colors.white : AppColors.primary),
                      side: const BorderSide(color: AppColors.border),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            InkWell(
              onTap: () => context.go('/reminders'),
              child: SectionTitle(title: 'Due today ($dueCount)', action: 'See all'),
            ),
            const SizedBox(height: 10),
            ...sampleTasks.map((task) {
              final done = doneTasks.contains(task.title);
              return Card(
                child: CheckboxListTile(
                  value: done,
                  onChanged: (_) => ref.read(doneTasksProvider.notifier).toggle(task.title),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14,
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done ? AppColors.secondaryText : null,
                    ),
                  ),
                  secondary: Text(done ? '${task.time} done' : task.time),
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: AppColors.primary,
                  dense: true,
                ),
              );
            }),
            const SizedBox(height: 20),
            SectionTitle(title: 'My pets & plants (${filteredItems.length})'),
            const SizedBox(height: 12),
            if (filteredItems.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text('No matching pets or plants found.', textAlign: TextAlign.center),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredItems.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: width < 400 ? 0.82 : 0.95,
                ),
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  final isFavorite = favorites.contains(item.id);
                  return InkWell(
                    onTap: () => context.push('/items/${item.id}'),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                item.type == IconType.pet ? Icons.pets : Icons.eco,
                                size: 45,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Expanded(
                                child: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              ),
                              IconButton(
                                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                                padding: EdgeInsets.zero,
                                onPressed: () => ref.read(favoriteItemsProvider.notifier).toggle(item.id),
                                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
                                  color: isFavorite ? AppColors.error : AppColors.secondaryText, size: 20),
                                tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
                              ),
                            ],
                          ),
                          Text(
                            item.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: item.description.startsWith('Overdue') ? AppColors.error : AppColors.secondaryText,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
