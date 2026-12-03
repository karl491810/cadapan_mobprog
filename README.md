# CampusLoop

CampusLoop is a Flutter social feed for Laboratory Activity 2A. The
`cadapan_mobprog` project builds on the Lab 1A newsfeed.

## Run locally

Open the project with Flutter 3.50.1 or a compatible Flutter SDK. Start an
Android emulator, then run:

```sh
flutter pub get
flutter run
```

Home shows ten dated posts. Tap Notifications for the twenty-item list.
People shows sample campus connections, and Profile shows the local profile.

## Laboratory Activity 2A discussion

The feed keeps the two Lab 1A posts and adds eight sample posts. Each Post stores its author, date, text, likes, comment count, share count, and optional image path. ListView.builder passes each visible entry to a reusable NewsFeedCard. Notifications use a list of twenty records with a name, post title, and description. ListView.separated builds each visible notification and its divider on demand. Both lists use their own length for itemCount, so new records can be added in one place.

A layout challenge was fitting long text beside an avatar on a phone. Expanded lets the author name and notification text wrap. For a text-only post, the card skips the image widget and its spacing. The like handler updates the selected post. The IndexedStack keeps each screen mounted, which preserves scroll position when switching tabs.

One tab list supplies the navigation items, screens, and AppBar titles. Adding People and Profile meant adding an entry and a screen for each. The CampusLoop name is used in the app and launcher labels, and the shared teal palette lives in constants.dart. Codex assisted with implementation, verification, and preparing the submission form.
