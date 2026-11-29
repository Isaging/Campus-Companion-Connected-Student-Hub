import 'package:material_ui/material_ui.dart';

import 'resource.dart';
import 'resource_detail_screen.dart';

/// Scrollable list of campus resources built with [ListView.builder].
///
/// Tapping any item navigates to [ResourceDetailScreen] with that item's own
/// [Resource] data.
class ResourceList extends StatelessWidget {
  final List<Resource> resources;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry padding;

  const ResourceList({
    super.key,
    this.resources = campusResources,
    this.shrinkWrap = false,
    this.physics,
    this.padding = const EdgeInsets.all(16),
  });

  IconData _iconForTitle(String title) {
    final normalized = title.toLowerCase();
    if (normalized.contains('library')) return Icons.local_library;
    if (normalized.contains('computer')) return Icons.computer;
    if (normalized.contains('student')) return Icons.support_agent;
    if (normalized.contains('clinic')) return Icons.local_hospital;
    return Icons.school;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final resource = resources[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(_iconForTitle(resource.title)),
            ),
            title: Text(resource.title),
            subtitle: Text(
              resource.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 18, color: Colors.amber),
                const SizedBox(width: 4),
                Text(resource.rating.toStringAsFixed(1)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => ResourceDetailScreen(
                    resource: resources[index],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// Standalone screen wrapper for [ResourceList] with an [AppBar].
class ResourceListScreen extends StatelessWidget {
  final List<Resource> resources;

  const ResourceListScreen({
    super.key,
    this.resources = campusResources,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Resources')),
      body: ResourceList(resources: resources),
    );
  }
}
