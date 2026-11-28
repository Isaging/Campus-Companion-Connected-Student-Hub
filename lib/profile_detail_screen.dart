import 'package:material_ui/material_ui.dart';

import 'user_profile.dart';

/// Read-only screen. It receives the finished profile from the card,
/// so it never calls the API itself.
class ProfileDetailScreen extends StatelessWidget {
  // The constructor is how data is passed between screens.
  final UserProfile profile;

  const ProfileDetailScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Material 3 adds a back arrow automatically on pushed routes.
      appBar: AppBar(title: const Text('Profile Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 64,
              backgroundImage: NetworkImage(profile.pictureUrl),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            profile.fullName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _DetailRow(icon: Icons.email, label: 'Email', value: profile.email),
          _DetailRow(icon: Icons.phone, label: 'Phone', value: profile.phone),
          _DetailRow(
            icon: Icons.location_on,
            label: 'Location',
            value: '${profile.city}, ${profile.country}',
          ),
          _DetailRow(
            icon: Icons.person,
            label: 'Username',
            value: profile.username,
          ),
          _DetailRow(icon: Icons.fingerprint, label: 'UUID', value: profile.uuid),
        ],
      ),
    );
  }
}

/// One reusable row: icon + label on top, value underneath.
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
