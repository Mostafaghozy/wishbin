# Wishbin

Wishbin is a Flutter app in development for organizing wishlists and sharing them with friends. It brings wishlist, friends, and account screens together in a single mobile app.

## Features

- Onboarding screens
- Login, registration, and password recovery screens
- Authentication repository with API calls and locally stored access tokens
- Main navigation for Home, Friends, Wishlist, and Profile
- Profile settings screens for account details, language, notifications, FAQ, and more

Some screens and actions are still UI scaffolding or placeholders; for example, the Friends and Wishlist screens are not yet implemented.

## Tech stack

- Flutter and Dart
- Dio for HTTP requests
- Shared Preferences for local token storage
- Urbanist font

## Getting started

### Requirements

- Flutter SDK with Dart 3.10 or later
- An Android or iOS development environment





To run the tests:

```bash
flutter test
```

## Backend configuration

Authentication requests use the API base URL configured in `lib/core/network/dio_client.dart`. Update it to point to your backend before using the authentication features in another environment.

## Project structure

```text
lib/
  core/       Shared constants, networking, themes, and utilities
  features/   Authentication, onboarding, home, friends, wishlist, and profile
  shared/     Reusable widgets
  main.dart   App entry point
assets/       App image assets
font/         Urbanist font files
```
