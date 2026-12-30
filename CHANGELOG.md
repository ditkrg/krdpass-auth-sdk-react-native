# Changelog

## [1.6.1] - 2026-12-30

### Fixed

- On Android, the `signIn` timeout covers the whole call, including the request to KRDPASS
  that comes before the app opens.
- On iOS, the signing keys are cached between token calls.
- Includes the 1.6.1 Android and iOS cores: ID token checks no longer fail on slow networks,
  a failed key download during `refreshTokens` no longer loses the session, a code exchange or
  refresh is never sent twice, and a signing key change no longer rejects valid tokens.
- The setup guide covers npm 12 and apps that use a scene delegate.

### Added

- Apps on Swift Package Manager, the default for new apps since React Native 0.89. Without it,
  iOS setup stopped with an error in those apps.

### Changed

- The iOS minimum is 15.1, the same as React Native's own. It was 15.5.

- CI builds React Native 0.89 and Expo SDK 58 as well as 0.86 and 57.

## [1.6.0] - 2026-08-18

Initial release.
