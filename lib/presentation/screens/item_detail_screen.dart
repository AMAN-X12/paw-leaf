
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../providers/providers.dart';
import '../widgets/item_photo.dart';
import '../../data/sample_data.dart';

class ItemDetailScreen extends ConsumerWidget {
  final String itemId;

  const ItemDetailScreen({super.key, required this.itemId});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    CareItem currentItem,
  ) async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete this item?'),
          content: Text('Do you want to delete ${currentItem.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(color: AppColors.error),
              ),
            ),
          ],
        );
      },
    );

    if (answer == true && context.mounted) {
      try {
        await ref.read(careItemsRepositoryProvider).remove(currentItem.id);
        if (context.mounted) context.go('/home');
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not delete item: $error')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(careItemsProvider);
    return itemsAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Item Details')),
        body: Center(child: Text('Could not load item: $error')),
      ),
      data: (items) => _buildForItems(context, ref, items),
    );
  }

  Widget _buildForItems(BuildContext context, WidgetRef ref, List<CareItem> items) {
    CareItem? item;

    for (final i in items) {
      if (i.id == itemId) {
        item = i;
        break;
      }
    }

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Item Details')),
        body: const Center(
          child: Text('Item not found'),
        ),
      );
    }
    final currentItem = item;

    final isPet = currentItem.type == IconType.pet;
    final species = findSpecies(currentItem.speciesId);
    final speciesLabel = species?.name ?? currentItem.speciesName;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Back', 
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(currentItem.name),
        actions: [
          IconButton(tooltip: 'Edit', 
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/items/${currentItem.id}/edit'),
          ),
          IconButton(tooltip: 'Delete', 
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.error,
            ),
            onPressed: () => _confirmDelete(context, ref, currentItem),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: ItemPhoto(
              itemId: currentItem.id,
              fallback: Center(
                child: Icon(
                  isPet ? Icons.pets : Icons.eco,
                  size: 65,
                  color: AppColors.secondaryText,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            currentItem.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            currentItem.speciesName,
            style: const TextStyle(color: AppColors.secondaryText),
          ),
          const SizedBox(height: 5),
          Text(
            currentItem.since,
            style: const TextStyle(color: AppColors.secondaryText),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  Icons.check_circle_outline,
                  'Log care',
                  () => context.push('/items/${currentItem.id}/log'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  Icons.notifications_none,
                  'Reminder',
                  () => context.push('/reminders/new?itemId=${currentItem.id}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  Icons.camera_alt_outlined,
                  'Photo',
                  () => context.push('/items/${currentItem.id}/photos'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Next reminders',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _reminderCard(
            Icons.restaurant,
            'Feed - ${currentItem.name}',
            'Daily 8:00',
          ),
          _reminderCard(
            Icons.medical_services_outlined,
            'Vet visit',
            '12 Dec',
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent care',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => context.push('/items/${currentItem.id}/log'),
                child: const Text('Care log >'),
              ),
            ],
          ),
          _careRow('Fed', 'Today 8:02'),
          _careRow('Walk note', 'Yesterday 17:40'),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Photos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => context.push('/items/${currentItem.id}/photos'),
                child: const Text('Timeline >'),
              ),
            ],
          ),
          Row(
            children: List.generate(
              4,
              (index) => Expanded(
                child: Container(
                  height: 65,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    color: AppColors.lightSurface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: ItemPhoto(
                    itemId: currentItem.id,
                    index: index,
                    fallback: const Icon(
                      Icons.image_outlined,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.eco_outlined),
              title: Text('Care tips for $speciesLabel'),
              subtitle: Text(
                isPet
                    ? 'General info, not vet advice'
                    : 'General care information',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/discover/${currentItem.speciesId}'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _reminderCard(IconData icon, String title, String time) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Text(
          time,
          style: const TextStyle(color: AppColors.secondaryText),
        ),
      ),
    );
  }

  Widget _careRow(String title, String time) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.circle, size: 9),
      title: Text(title),
      trailing: Text(
        time,
        style: const TextStyle(color: AppColors.secondaryText),
      ),
    );
  }
}
