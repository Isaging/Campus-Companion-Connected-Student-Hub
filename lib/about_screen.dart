import 'package:material_ui/material_ui.dart';

import 'app_drawer.dart';
import 'home_screen.dart';

/// Sample student identity carried over from the Midterm Campus Companion app.
/// Update these constants if your Midterm used different sample details.
const String _sampleStudentName = 'Joyce Alvarez';
const String _sampleStudentInitials = 'JA';
const String _sampleStudentId = '202402770';
const String _sampleStudentProgram = 'BS Computer Science';
const String _sampleStudentCampus =
    'Cavite State University — Don Severino de las Alas Campus';
const String _sampleStudentCourse =
    'DCIT 26 - Application Development and Emerging Technologies';

/// About screen reachable from [AppDrawer].
///
/// Treated as a distinct root route on the single root Flutter [Navigator]
/// (no nested Navigator). Reuses the Campus Companion visual theme and sample
/// student identity from the Midterm, alongside group and feature information
/// for the Finals Hub.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _goHome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      drawer: const AppDrawer(currentSection: AppDrawerSection.about),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Sample student identity card (continuity from Midterm).
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: colorScheme.primaryContainer,
                    child: Text(
                      _sampleStudentInitials,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _sampleStudentName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$_sampleStudentProgram • Sample Student Identity',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: Column(
              children: const [
                _InfoTile(
                  icon: Icons.badge_outlined,
                  label: 'Student Number',
                  value: _sampleStudentId,
                ),
                Divider(height: 1),
                _InfoTile(
                  icon: Icons.account_balance_outlined,
                  label: 'Campus',
                  value: _sampleStudentCampus,
                ),
                Divider(height: 1),
                _InfoTile(
                  icon: Icons.book_outlined,
                  label: 'Course',
                  value: _sampleStudentCourse,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Application overview card.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.school, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Campus Companion: Connected Student Hub',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Expanding the Midterm Campus Companion Student Hub into a '
                    'connected Flutter application with Drawer & stack '
                    'navigation, campus resource exploration, and live '
                    'community profile discovery.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      Chip(label: Text('Drawer & Stack Nav')),
                      Chip(label: Text('Campus Resources')),
                      Chip(label: Text('Random User API')),
                      Chip(label: Text('Git & GitHub')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Group AusFitious roster and contributions.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Group AusFitious',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const _InfoTile(
                    icon: Icons.explore_outlined,
                    label: 'Alvarez, Joyce',
                    value: 'Navigation & App Shell',
                  ),
                  const _InfoTile(
                    icon: Icons.library_books_outlined,
                    label: 'Ronario, Johanne Carl',
                    value: 'Campus Resources List & Details',
                  ),
                  const _InfoTile(
                    icon: Icons.cloud_outlined,
                    label: 'Metillo, Mike Angelo',
                    value: 'Community Profile API Feature',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Direct button back to Home while keeping the Drawer available.
          FilledButton.icon(
            onPressed: () => _goHome(context),
            icon: const Icon(Icons.home_outlined),
            label: const Text('Go Home'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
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
