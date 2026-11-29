import 'package:material_ui/material_ui.dart';

import 'app_drawer.dart';
import 'profile_screen.dart';
import 'resource.dart';
import 'resource_list.dart';

/// Main landing screen of Campus Companion: Connected Student Hub.
///
/// Features:
/// - Navigation Drawer with Home and About entries ([AppDrawer]).
/// - A Community Profile card that opens [ProfileScreen] with [Navigator.push].
/// - Embedded scrollable list of campus resources ([ResourceList]).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openProfile(BuildContext context) {
    // Push Profile onto the stack so the AppBar back arrow pops back to Home.
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const ProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      drawer: const AppDrawer(currentSection: AppDrawerSection.home),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome banner echoing the Midterm Campus Companion identity.
          Card(
            color: colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: colorScheme.primary,
                    child: Icon(
                      Icons.school,
                      size: 28,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, Joyce!',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Connected Student Hub • CvSU Indang',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onPrimaryContainer.withValues(
                              alpha: 0.85,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Stack-navigation entry point to the Community Profile screen.
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: colorScheme.secondaryContainer,
                child: Icon(
                  Icons.people_alt_outlined,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              title: const Text('Community Profile'),
              subtitle: const Text(
                'Discover a generated campus community member',
              ),
              trailing: FilledButton.tonal(
                onPressed: () => _openProfile(context),
                child: const Text('View'),
              ),
              onTap: () => _openProfile(context),
            ),
          ),
          const SizedBox(height: 20),

          // Campus Resources section header.
          Row(
            children: [
              Icon(
                Icons.menu_book_outlined,
                size: 20,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Campus Resources',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '${campusResources.length} available',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Embedded Member 2 resource list (outer ListView handles scrolling).
          const ResourceList(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}
