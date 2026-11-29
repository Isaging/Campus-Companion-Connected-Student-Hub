import 'package:material_ui/material_ui.dart';

import 'about_screen.dart';
import 'home_screen.dart';

/// Identifies which top-level destination in [AppDrawer] is currently active.
enum AppDrawerSection { home, about }

/// Shared navigation drawer for the top-level screens ([HomeScreen] and
/// [AboutScreen]).
///
/// Uses the single root Flutter [Navigator] with [Navigator.pushAndRemoveUntil]
/// (built-in API, no nested Navigator) so switching between Home and About
/// treats each as a distinct root route without piling up the stack.
class AppDrawer extends StatelessWidget {
  final AppDrawerSection currentSection;

  const AppDrawer({super.key, required this.currentSection});

  void _navigateTo(
    BuildContext context, {
    required AppDrawerSection target,
    required Widget destination,
  }) {
    // Close the drawer before performing route navigation.
    Navigator.pop(context);

    // Do nothing if the user selected the screen that is already visible.
    if (target == currentSection) return;

    // Clear the previous route stack so Drawer navigation never piles up.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(builder: (_) => destination),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primary,
                  colorScheme.primary.withValues(alpha: 0.82),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: colorScheme.onPrimary,
                      child: Icon(
                        Icons.school,
                        size: 28,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Campus Companion',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Connected Student Hub',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onPrimary.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ListTile(
            leading: Icon(
              currentSection == AppDrawerSection.home
                  ? Icons.home
                  : Icons.home_outlined,
            ),
            title: const Text('Home'),
            subtitle: const Text('Campus resources & profile'),
            selected: currentSection == AppDrawerSection.home,
            onTap: () => _navigateTo(
              context,
              target: AppDrawerSection.home,
              destination: const HomeScreen(),
            ),
          ),
          ListTile(
            leading: Icon(
              currentSection == AppDrawerSection.about
                  ? Icons.info
                  : Icons.info_outline,
            ),
            title: const Text('About'),
            subtitle: const Text('Student identity & app details'),
            selected: currentSection == AppDrawerSection.about,
            onTap: () => _navigateTo(
              context,
              target: AppDrawerSection.about,
              destination: const AboutScreen(),
            ),
          ),
          const Spacer(),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.groups_outlined,
                  size: 18,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Group AusFitious • DCIT 26',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
