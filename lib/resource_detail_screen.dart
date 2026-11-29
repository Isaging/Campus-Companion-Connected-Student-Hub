import 'package:material_ui/material_ui.dart';

import 'resource.dart';

/// Read-only detail screen for a single campus [Resource].
///
/// Receives the tapped [resource] through its constructor and displays its
/// ID (as plain data, not a widget Key), title, description, and rating.
class ResourceDetailScreen extends StatelessWidget {
  final Resource resource;

  const ResourceDetailScreen({super.key, required this.resource});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // Material 3 adds a back arrow automatically on pushed routes.
      appBar: AppBar(title: const Text('Resource Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(
                      Icons.school,
                      size: 36,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    resource.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 20, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        '${resource.rating.toStringAsFixed(1)} / 5.0',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _DetailRow(
            icon: Icons.tag,
            label: 'ID',
            value: resource.id,
          ),
          _DetailRow(
            icon: Icons.title,
            label: 'Title',
            value: resource.title,
          ),
          _DetailRow(
            icon: Icons.description,
            label: 'Description',
            value: resource.description,
          ),
          _DetailRow(
            icon: Icons.star_rate,
            label: 'Rating',
            value: '${resource.rating.toStringAsFixed(1)} / 5.0',
          ),
        ],
      ),
    );
  }
}

/// One reusable detail row: icon, field label, and plain text value.
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}
