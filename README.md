# Flutter Basics

**My first five Flutter exercises, collected into a single menu app so each lesson can be opened, run and compared.**

Every Flutter developer starts with the same questions: how do I show text, change the app bar, add spacing, place an icon, combine widgets? This project keeps the answers together, one small screen per concept, behind a simple list.

> **Status:** complete learning collection. Nothing to configure and nothing to log in to.

---

## Why this project exists

Learning Flutter is easiest when you can see a concept in isolation. Instead of leaving the early exercises scattered across separate folders, they are gathered here as a **progressive learning path**, from the smallest possible screen to a mini challenge that combines everything.

It also acts as a record of progress: it shows where the journey began, and each exercise is a short, readable file.

## What it can be used for

- A quick reference for core widgets (`Scaffold`, `AppBar`, `Text`, `Container`, `Icon`, `Column`, buttons)
- A study aid for beginners
- A first-day project for anyone starting Flutter

## The exercises

| # | Exercise | What it teaches |
|---|---|---|
| 1 | **Hello World** | The smallest possible Flutter screen: `Scaffold`, `Center`, `Text` |
| 2 | **Hello, IT Students** | `AppBar`, a centred title, and text styling (size, weight, letter spacing, colour) |
| 3 | **Box model** | `Container` with margin, padding, colour and fixed size, and how they interact |
| 4 | **Icon page** | Displaying an `Icon` with a custom colour and size |
| 5 | **Mini challenge** | Everything together: a `Column` with a network image, an `ElevatedButton.icon`, a `FloatingActionButton`, margins and padding |

## How it is organised

The home screen is a `ListView` of exercises. Tapping one opens it with `Navigator.push`, and the back arrow returns to the menu. Each exercise is a self-contained widget in its own file, so you can read or reuse any one of them.

```
lib/
  main.dart                      Menu app and navigation
  exercises/
    hello_world.dart
    hello_it_students.dart
    box_model.dart
    icon_page.dart
    mini_challenge.dart
test/
  widget_test.dart               Menu opens an exercise
```

## Tech stack

- Flutter and Dart (version constraint is in `pubspec.yaml`)
- Material widgets only, no third-party packages

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an emulator, device or Chrome.

```bash
git clone https://github.com/AnnieWK/flutter-basics.git
cd flutter-basics
flutter pub get
flutter run
flutter test
```

## What this project demonstrates

- The core Flutter building blocks and how widgets nest
- Layout with `Container`, `Column`, margin and padding
- Basic navigation with `Navigator.push`
- Splitting code into small files by responsibility
- A growing skill set, from first screen to combined layouts

## What came next

These exercises led to the larger projects in this account: KudiLink, MediConnect, NovaFlix and Sweet Swap.
