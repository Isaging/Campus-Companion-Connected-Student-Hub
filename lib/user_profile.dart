/// A small data model for ONE community member.
/// It only keeps the eight fields we are allowed to show.
/// Password, salt and hash are never read from the API at all.
class UserProfile {
  final String fullName;
  final String pictureUrl;
  final String email;
  final String phone;
  final String city;
  final String country;
  final String username;
  final String uuid;

  const UserProfile({
    required this.fullName,
    required this.pictureUrl,
    required this.email,
    required this.phone,
    required this.city,
    required this.country,
    required this.username,
    required this.uuid,
  });

  /// factory = a constructor that builds the object from a JSON Map.
  /// jsonDecode gives us a `Map<String, dynamic>`, so we read keys by name.
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    // Nested objects are Maps too. We only drill into the keys we need.
    final name = json['name'] as Map<String, dynamic>;
    final picture = json['picture'] as Map<String, dynamic>;
    final location = json['location'] as Map<String, dynamic>;
    final login = json['login'] as Map<String, dynamic>;

    return UserProfile(
      // Combine first + last into the single name we display.
      fullName: '${name['first']} ${name['last']}',
      pictureUrl: picture['large'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      city: location['city'] as String,
      country: location['country'] as String,
      // From "login" we read ONLY username and uuid - not password/salt/hash.
      username: login['username'] as String,
      uuid: login['uuid'] as String,
    );
  }
}
