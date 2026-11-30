
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/sample_data.dart';

class ItemDetailScreen extends StatelessWidget {
  final String itemId;

  const ItemDetailScreen({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    final item = findItem(itemId) ?? sampleItems.first;
    final isPet = item.type == IconType.pet;
    final species = findSpecies(item.speciesId);
    final speciesLabel = species?.name ?? item.speciesName;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(item.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => context.push('/items/${item.id}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () => _confirmDelete(context, item.name),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Hero photo
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: Icon(
                isPet ? Icons.pets : Icons.eco,
                size: 65,
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            item.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Text(
            item.speciesName,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 5),

          Text(
            item.since,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // Quick actions
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  context,
                  Icons.check_circle_outline,
                  'Log care',
                  () => context.push('/items/${item.id}/log'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  context,
                  Icons.notifications_none,
                  'Reminder',
                  () => context.push('/reminders/new?itemId=${item.id}'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  context,
                  Icons.camera_alt_outlined,
                  'Photo',
                  () => context.push('/items/${item.id}/photos'),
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

          _reminderCard(Icons.restaurant, 'Feed - ${item.name}', 'Daily 8:00'),
          _reminderCard(Icons.medical_services_outlined, 'Vet visit', '12 Dec'),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent care',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => context.push('/items/${item.id}/log'),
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
                onPressed: () => context.push('/items/${item.id}/photos'),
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
                  child: const Icon(Icons.image_outlined, color: Colors.grey),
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
              onTap: () => context.push('/discover/${item.speciesId}'),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, String name) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete $name?'),
        content: const Text(
          'This removes the profile with its reminders, care log and photos.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.go('/home');
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
    BuildContext context,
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
        trailing: Text(time, style: const TextStyle(color: Colors.grey)),
      ),
    );
  }

  Widget _careRow(String title, String time) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.circle, size: 9),
      title: Text(title),
      trailing: Text(time, style: const TextStyle(color: Colors.grey)),
    );
  }
}
