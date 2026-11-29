import 'package:material_ui/material_ui.dart';

import 'community_profile_card.dart';

/// Host screen for the Community Profile API widget ([CommunityProfileCard]).
///
/// Opened from Home via [Navigator.push]. Because this screen does not attach
/// a Drawer, the [AppBar] automatically displays a back arrow that pops back
/// to Home.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Community Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Featured Community Member',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap the profile card or photo to inspect full details, or tap '
            'Refresh to fetch a new generated member.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),

          // Member 3's API-powered community profile widget.
          const CommunityProfileCard(),
          const SizedBox(height: 16),

          Card(
            color: colorScheme.surfaceContainerLow,
            child: ListTile(
              leading: Icon(
                Icons.verified_user_outlined,
                color: colorScheme.primary,
              ),
              title: const Text('Privacy & Live Data'),
              subtitle: const Text(
                'Loaded asynchronously from randomuser.me. Sensitive login '
                'fields such as passwords, salts, and hashes are never stored '
                'or displayed.',
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Explicit pop action in addition to the AppBar back arrow.
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}
