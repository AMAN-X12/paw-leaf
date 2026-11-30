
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

  HomeViewState viewState = HomeViewState.data;

  late final Set<String> _doneTasks = {
    for (final t in sampleTasks)
      if (t.isDone) t.title,
  };

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(careItemsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Care'),
        actions: [
          IconButton(
            onPressed: () => context.go('/discover'),
            icon: const Icon(Icons.search),
          ),
          PopupMenuButton<HomeViewState>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              setState(() => viewState = value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: HomeViewState.loading,
                child: Text('Preview: Loading'),
              ),
              PopupMenuItem(
                value: HomeViewState.empty,
                child: Text('Preview: Empty'),
              ),
              PopupMenuItem(
                value: HomeViewState.error,
                child: Text('Preview: Error'),
              ),
              PopupMenuItem(
                value: HomeViewState.data,
                child: Text('Preview: With data'),
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(items),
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
    switch (viewState) {
      case HomeViewState.loading:
        return const Center(child: CircularProgressIndicator());

      case HomeViewState.empty:
        return _buildEmpty();

      case HomeViewState.error:
        return _buildError();

      case HomeViewState.data:
        if (items.isEmpty) {
          return _buildEmpty();
        }
        return _buildData(items);
    }
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.pets, size: 56),
            const SizedBox(height: 16),
            const Text(
              'Nothing here yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Add your first pet or plant\nto start your care diary.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: '+ Add pet or plant',
              onPressed: () => context.push('/items/new'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go('/discover'),
              child: const Text('or find species in Discover'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 56),
          const SizedBox(height: 16),
          const Text("Couldn't load your care list"),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              setState(() => viewState = HomeViewState.data);
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildData(List<CareItem> items) {
    final filteredItems = items.where((item) {
      if (selectedFilter == 'Pets') {
        return item.type == IconType.pet;
      }

      if (selectedFilter == 'Plants') {
        return item.type == IconType.plant;
      }

      return true;
    }).toList();

    final dueCount =
        sampleTasks.where((t) => !_doneTasks.contains(t.title)).length;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Row(
          children: ['All', 'Pets', 'Plants'].map((filter) {
            final selected = selectedFilter == filter;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(filter),
                selected: selected,
                onSelected: (_) {
                  setState(() {
                    selectedFilter = filter;
                  });
                },
                selectedColor: AppColors.primary,
                backgroundColor: Colors.white,
                showCheckmark: false,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AppColors.primary,
                ),
                side: const BorderSide(color: AppColors.border),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        InkWell(
          onTap: () => context.go('/reminders'),
          child: SectionTitle(
            title: 'Due today ($dueCount)',
            action: 'See all',
          ),
        ),

        const SizedBox(height: 10),

        ...sampleTasks.map((task) {
          final done = _doneTasks.contains(task.title);

          return Card(
            child: CheckboxListTile(
              value: done,
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _doneTasks.add(task.title);
                  } else {
                    _doneTasks.remove(task.title);
                  }
                });
              },
              title: Text(
                task.title,
                style: TextStyle(
                  fontSize: 13,
                  decoration: done ? TextDecoration.lineThrough : null,
                  color: done ? AppColors.secondaryText : null,
                ),
              ),
              secondary: Text(
                done ? '${task.time} done' : task.time,
                style: const TextStyle(fontSize: 11),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.primary,
              dense: true,
            ),
          );
        }),

        const SizedBox(height: 20),

        SectionTitle(
          title: 'My pets & plants (${filteredItems.length})',
        ),

        const SizedBox(height: 12),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filteredItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.95,
          ),
          itemBuilder: (context, index) {
            final item = filteredItems[index];

            return InkWell(
              onTap: () => context.push('/items/${item.id}'),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(8),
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
                          item.type == IconType.pet
                              ? Icons.pets
                              : Icons.eco,
                          size: 45,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.description,
                      style: TextStyle(
                        color: item.description.startsWith('Overdue')
                            ? AppColors.error
                            : AppColors.secondaryText,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 80),
      ],
    );
  }
}
