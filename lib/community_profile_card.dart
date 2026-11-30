import 'package:material_ui/material_ui.dart';

import 'profile_detail_screen.dart';
import 'profile_service.dart';
import 'user_profile.dart';

/// A card that loads one profile itself and redraws when the state changes.
class CommunityProfileCard extends StatefulWidget {
  const CommunityProfileCard({super.key});

  @override
  State<CommunityProfileCard> createState() => _CommunityProfileCardState();
}

class _CommunityProfileCardState extends State<CommunityProfileCard> {
  final ProfileService _service = ProfileService();

  // null means "nothing loaded yet", so we show the spinner.
  UserProfile? _profile;
  String? _errorMessage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile(); // start fetching as soon as the card appears
  }

  Future<void> _loadProfile() async {
    // setState tells Flutter to rebuild the widget with the new state.
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // await waits for the web request without blocking the UI.
      final profile = await _service.fetchProfile();
      setState(() {
        _profile = profile;
        _isLoading = false;
      });
    } catch (e) {
      // Convert the exception into text the user can actually read.
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  void _openDetail() {
    final profile = _profile;
    if (profile == null) return; // nothing to show yet

    // Navigator.push opens the detail screen and keeps this screen on the
    // stack, so the AppBar back arrow returns here.
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => ProfileDetailScreen(profile: profile),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1. Loading state
    if (_isLoading) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    // 2. Error state, with a Retry button that fetches again
    if (_errorMessage != null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 40),
              const SizedBox(height: 8),
              Text(_errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _loadProfile,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. Success state: picture, name, and a Refresh button
    final profile = _profile!;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16), 
        leading: GestureDetector(
          onTap: _openDetail, // tapping the picture also opens detail
          child: CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(profile.pictureUrl),
          ),
        ),
        title: Text(profile.fullName),
        trailing: IconButton(
          onPressed: _loadProfile, // Refresh gets a brand-new profile
          tooltip: 'Refresh',
          icon: const Icon(Icons.refresh),
        ),
        onTap: _openDetail, // tapping the card opens detail
      ),
    );
  }
}
