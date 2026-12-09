# CampusLoop

CampusLoop is a Flutter app for Laboratory Activities 2A and 3A. The
`cadapan_mobprog` project builds on the Lab 1A newsfeed.

## Run locally

Open the project with Flutter 3.50.1 or a compatible Flutter SDK. Start an
Android emulator, then run:

```sh
flutter pub get
flutter run
```

Home shows ten dated posts. Tap Notifications for the twenty-item list.
People shows sample campus connections. Profile opens the Posts, About, and Photos tabs.

## Laboratory Activity 2A discussion

The feed keeps the two Lab 1A posts and adds eight sample posts. Each Post stores its author, date, text, likes, comment count, share count, and optional image path. ListView.builder passes each visible entry to a reusable NewsFeedCard. Notifications use a list of twenty records with a name, post title, and description. ListView.separated builds each visible notification and its divider on demand. Both lists use their own length for itemCount, so new records can be added in one place.

A layout challenge was fitting long text beside an avatar on a phone. Expanded lets the author name and notification text wrap. For a text-only post, the card skips the image widget and its spacing. The like handler updates the selected post. The IndexedStack keeps each screen mounted, which preserves scroll position when switching tabs.

One tab list supplies the navigation items, screens, and AppBar titles. Adding People and Profile meant adding an entry and a screen for each. The CampusLoop name is used in the app and launcher labels, and the shared teal palette lives in constants.dart. Codex assisted with implementation, verification, and preparing the submission form.

## Laboratory Activity 3A discussion

I added ProfileScreen as another destination in HomeScreen’s existing bottom navigation. I used a Stack to overlap the avatar with the cover photo and a Wrap to keep the Follow and Message buttons usable at narrow widths. A DefaultTabController keeps the tab labels and tab views in sync. PostCard is shared between Home and the profile’s Posts tab, while CustomInfo presents details in both Notifications and About. The Photos tab uses GridView.builder to lay out the local images in three columns.

One challenge was scrolling through the header and tab content together. I used NestedScrollView with a pinned TabBar so the cover and profile details can scroll away while the tabs stay accessible. I also needed to support assets, web URLs, and empty values in the same layout. AppPhoto checks the source and supplies a fallback when an image is unavailable. For a text-only post, PostCard skips the attachment area so the card retains its normal spacing.

The profile uses sample follower counts, my cat photo, and the FORMBOUND cover and shirt photos. Codex assisted with coding, testing, and preparing the submission materials.
