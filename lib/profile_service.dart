import 'dart:convert'; // jsonDecode lives here

import 'package:http/http.dart' as http;

import 'user_profile.dart';

/// The only class that talks to the web API.
class ProfileService {
  static const String _endpoint = 'https://randomuser.me/api';

  /// async marks a function that waits; it returns a `Future<UserProfile>`.
  Future<UserProfile> fetchProfile() async {
    late http.Response response;

    try {
      // await pauses THIS function until the reply arrives, without freezing
      // the UI. Airplane mode makes http.get throw, so we catch it below.
      response = await http.get(Uri.parse(_endpoint));
    } catch (e) {
      throw Exception('Network error: could not reach the server. '
          'Check your internet connection. ($e)');
    }

    // A 200 means "OK". Anything else is a readable, specific error.
    if (response.statusCode != 200) {
      throw Exception('Server error: expected status 200 but got '
          '${response.statusCode}.');
    }

    // The body is a String; jsonDecode turns it into a Dart Map.
    final Map<String, dynamic> data;
    try {
      data = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Invalid data: the response was not valid JSON. ($e)');
    }

    // randomuser.me puts members inside a "results" list. Check it exists.
    final results = data['results'];
    if (results == null || results is! List || results.isEmpty) {
      throw Exception('Invalid data: "results" is missing or empty.');
    }

    // fromJson may also fail if the API changes its shape.
    try {
      return UserProfile.fromJson(results.first as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Invalid data: a profile could not be read. ($e)');
    }
  }
}
