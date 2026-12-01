# tito_chatui

A Flutter chat UI demo with a home screen and a working (local-only) chat screen.

## Features

- Home screen with a category selector (Messages, Online, Groups, Request),
  a horizontally scrolling favourite-contacts strip and a recent-chats list
  with unread highlighting and "New" badges.
- Tap a recent chat or a favourite contact to open the conversation.
- Chat screen: message bubbles (mine on the right, theirs on the left) with
  timestamps, newest message pinned to the bottom, an empty state, and an
  input bar. Text is trimmed; blank input cannot be sent (the send button is
  disabled); the keyboard "send" action also works.
- All data is in-memory sample data; nothing is persisted or sent anywhere.

## Project layout

```
lib/
  main.dart                    app entry, MaterialApp
  models/                      User, Message and sample data
  screens/home_screen.dart     home screen
  screens/chat_screen.dart     conversation screen
  widgets/                     category selector, favourites, recent chats
  shared/constants.dart        theme colours
  shared/format.dart           time formatting helper
assets/images/                 avatar images (declared in pubspec.yaml)
test/widget_test.dart          widget and unit tests
```

## Getting started

Requires Flutter with Dart `>=2.19.2 <3.0.0`.

```
flutter pub get
flutter run
flutter test
```

## Customising

Edit `lib/models/message_model.dart` to change contacts and sample chats, and
`lib/shared/constants.dart` for colours. Avatars use the images in
`assets/images/`.
