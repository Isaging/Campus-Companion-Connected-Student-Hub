# Campus Companion: Connected Student Hub

**Course:** DCIT 26 – Application Development and Emerging Technologies  
**Institution:** Cavite State University – Don Severino de las Alas Campus, Indang, Cavite  
**Assessment:** Finals Practical Laboratory Examination (Laboratory Activities 5–8)

## Overview

**Campus Companion: Connected Student Hub** is a Flutter mobile application that expands the Midterm Campus Companion Student Hub into a connected campus experience. It integrates four core features:

1. **Navigation & App Shell (Lab 5):** Separate `Home`, `Profile`, and `About` screens using Flutter's built-in `Navigator`, `MaterialPageRoute`, and `Drawer` widgets (single root `Navigator`, no nested `Navigator`, and no third-party navigation package).
2. **Campus Resources & Details (Lab 6):** A scrollable list of structured campus resources embedded on the Home screen, passing the selected resource object to a dynamic Resource Detail screen.
3. **Community Profile Web API (Lab 7):** Asynchronous HTTP/JSON integration with `https://randomuser.me/api` featuring loading, error/retry, refresh, and a profile detail view while excluding sensitive fields (`password`, `salt`, `hash`).
4. **Git & GitHub Version Control (Lab 8):** Collaborative repository history with clear commits, documentation, and verification screenshots in `evidence/`.

## GitHub Repository

- **Repository URL:** https://github.com/Isaging/Campus-Companion-Connected-Student-Hub

## Group Roster

**Group Name:** AusFitious

| No. | Member Name            | Assigned Role |
| --- | ---                    | ---           |
| 1   | Alvarez, Joyce         | Navigation & App Shell |
| 2   | Ronario, Johanne Carl  | Campus Resources List & Details |
| 3   | Metillo, Mike Angelo   | Community Profile Web API Integration |

### Contribution Table

| Name | Files | Main contribution |
| --- | --- | --- |
| Joyce Alvarez | `main.dart`, `app_drawer.dart`, `home_screen.dart`, `profile_screen.dart`, `about_screen.dart` | Navigation and app shell |
| Johanne Carl Ronario | `resource.dart`, `resource_list.dart`, `resource_detail_screen.dart` | Campus Resources and detail |
| Mike Angelo Metillo | `user_profile.dart`, `profile_service.dart`, `community_profile_card.dart`, `profile_detail_screen.dart` | Random User API |

## Individual Contribution Map

### Joyce Alvarez — Navigation & App Shell
- **Files:** `lib/main.dart`, `lib/app_drawer.dart`, `lib/home_screen.dart`, `lib/profile_screen.dart`, `lib/about_screen.dart`, `test/widget_test.dart`
- **Responsibilities:**
  - Configured `MaterialApp` and the shared Campus Companion Material 3 theme in `lib/main.dart`.
  - Built `AppDrawer` with **Home** and **About** menu entries using `Navigator.pushAndRemoveUntil` after closing the drawer so the navigation stack does not pile up.
  - Built `HomeScreen` with a **Community Profile** card/button that opens `ProfileScreen` via `Navigator.push`, and embedded Johanne's `ResourceList` on Home.
  - Built `ProfileScreen` as the host for Angelo's `CommunityProfileCard`, with the `AppBar` back arrow and a **Back to Home** button handling `Navigator.pop`.
  - Built `AboutScreen` reusing the Midterm Campus Companion theme and sample student identity, now showing the student profile picture from `assets/posa.jpg` and the `assets/ilovecvsu.jpg` image, with a **Go Home** button while keeping the Drawer available.
  - Added widget tests verifying Home resources, Profile push/pop, and Drawer navigation without stacking.

### Johanne Carl Ronario — Campus Resources & Detail
- **Files:** `lib/resource.dart`, `lib/resource_list.dart`, `lib/resource_detail_screen.dart`, `test/resource_test.dart`
- **Responsibilities:**
  - Created the `Resource` data model (`id`, `title`, `description`, `rating`) and built-in `campusResources` collection (`Library`, `Computer Laboratory`, `Student Services`, and `Campus Clinic`).
  - Built `ResourceList` using `ListView.builder` with `Card` / `ListTile` items and `onTap` navigation.
  - Passed each selected resource via `Navigator.push` with `MaterialPageRoute(builder: (_) => ResourceDetailScreen(resource: resources[index]))` so every item displays its own data.
  - Built `ResourceDetailScreen` displaying the resource ID (as plain display data, not a Flutter widget `Key`), title, description, and rating.
  - Added unit and widget tests in `test/resource_test.dart`.

### Mike Angelo Metillo — Random User API & Community Profile
- **Files:** `lib/user_profile.dart`, `lib/profile_service.dart`, `lib/community_profile_card.dart`, `lib/profile_detail_screen.dart`, `pubspec.yaml`, `android/app/src/main/AndroidManifest.xml`, `evidence/README.md`
- **Responsibilities:**
  - Initialized the Flutter project and added the `http` dependency to `pubspec.yaml`, plus `<uses-permission android:name="android.permission.INTERNET"/>` in `android/app/src/main/AndroidManifest.xml`.
  - Created `UserProfile.fromJson` to parse only safe display fields (`fullName`, `pictureUrl`, `email`, `phone`, `city`, `country`, `username`, `uuid`) while skipping `password`, `salt`, and `hash` entirely.
  - Implemented `ProfileService.fetchProfile()` using `async`/`await`, `jsonDecode`, HTTP 200 status checks, `try`/`catch` network error handling, and empty/invalid response validation.
  - Built `CommunityProfileCard` with loading (`CircularProgressIndicator`), readable error + **Retry** button, **Refresh** action, and tap-to-open navigation to `ProfileDetailScreen`.
  - Built `ProfileDetailScreen` to display the selected community profile's details cleanly.

## Project Structure

```text
lib/
├── main.dart                     # MaterialApp entry point & Campus Companion theme (Joyce)
├── app_drawer.dart               # Navigation Drawer for Home & About (Joyce)
├── home_screen.dart              # Landing screen: Profile entry + embedded ResourceList (Joyce)
├── profile_screen.dart           # Host screen for CommunityProfileCard (Joyce)
├── about_screen.dart             # About screen with Midterm theme & sample student identity (Joyce)
├── resource.dart                 # Resource data model & campusResources list (Johanne)
├── resource_list.dart            # Scrollable ListView.builder of resources (Johanne)
├── resource_detail_screen.dart   # Dynamic detail screen for a selected resource (Johanne)
├── user_profile.dart             # Safe UserProfile model parsed from JSON (Angelo)
├── profile_service.dart          # Async HTTP client for https://randomuser.me/api (Angelo)
├── community_profile_card.dart   # Stateful API widget: loading, error/retry, refresh (Angelo)
└── profile_detail_screen.dart    # Read-only detail view for a fetched community profile (Angelo)
test/
├── resource_test.dart            # Campus resources unit & widget tests
└── widget_test.dart              # Navigation, Drawer, and Home/Profile/About widget tests
evidence/
└── README.md                     # Screenshot checklist for exam verification
assets/
├── posa.jpg                      # Sample student profile picture (About screen)
└── ilovecvsu.jpg                 # About section image
```

## Navigation Architecture Note

This project uses a **single root Flutter `Navigator`** provided by `MaterialApp` with built-in `MaterialPageRoute` transitions (no nested `Navigator` and no third-party navigation packages):

- **Drawer (`Home` ↔ `About`):** Closes the drawer with `Navigator.pop(context)` and replaces the route stack using `Navigator.pushAndRemoveUntil(..., (route) => false)` so `Home` and `About` behave as distinct root destinations without piling up routes.
- **Stack Navigation (`Home` → `Profile` → `Profile Details`, and `Home` → `Resource Details`):** Uses `Navigator.push` so the `AppBar` back arrow and explicit back actions pop cleanly to the previous screen.

## Setup & Run Instructions

### Prerequisites
- Flutter SDK installed and on your `PATH` (Dart SDK `^3.14.0`)
- An Android emulator, physical Android device (with USB debugging enabled), Chrome, or Windows desktop target
- Active internet connection to fetch live profiles from `https://randomuser.me/api`

The About screen images live in `assets/` and are already registered in
`pubspec.yaml` under `flutter: assets: - assets/`, so `flutter pub get` is all
that is needed — no manual asset setup.

### Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Isaging/Campus-Companion-Connected-Student-Hub.git
   cd Campus-Companion-Connected-Student-Hub
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Check connected devices:**
   ```bash
   flutter devices
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```
   *(Or specify a target device, e.g. `flutter run -d chrome` or `flutter run -d android`.)*

5. **Run static analysis and tests:**
   ```bash
   flutter analyze
   flutter test
   ```

6. **Build a release APK (optional):**
   ```bash
   flutter build apk --release
   ```

## Privacy & Verification Evidence

- **Privacy:** The app never stores or displays `password`, `salt`, or `hash` fields from the Random User API, and no access tokens, API keys, or private credentials are committed to the repository.
- **Android Internet Permission:** `<uses-permission android:name="android.permission.INTERNET"/>` is configured in `android/app/src/main/AndroidManifest.xml` for both debug and release builds.
- **Screenshots:** Verification screenshots of the running app and GitHub commit history are stored in `evidence/` (see `evidence/README.md` for the checklist).
