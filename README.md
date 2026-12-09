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

One tab list supplies the navigation items, screens, and AppBar titles. Adding People and Profile meant adding an entry and a screen for each. The CampusLoop name is used in the app and launcher labels, and the shared teal palette lives in constants.dart.

## Laboratory Activity 3A discussion

I added the Profile screen to the existing bottom navigation. I used a Stack to place the cat photo over the FORMBOUND cover and a Wrap to keep the Follow and Message buttons on screen at smaller widths. I reused PostCard for the profile post and CustomInfo for the About details. The Photos tab uses GridView.builder to display the cover, shirt photo, and profile photo in three columns.

The main challenge was getting the profile header and tab content to scroll together. I used NestedScrollView and pinned the TabBar so the tabs stay visible when the header scrolls away. I also needed one way to handle local images, URLs, and blank values. AppPhoto chooses how to load the image and shows a fallback if it cannot load. When a post has no attachment, PostCard skips that space.

I checked Posts, About, and Photos on Medium Phone. I also checked that the feed and notifications show pictures when available and that a notification with no avatar shows the default icon.
