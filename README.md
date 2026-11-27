# Custom Photos

A Cupertino photo browser that reads the Apple Photos library through Riverpod providers.

**Reviewed 2026-11-27** · 2026-05-29 → 2026-05-29 · 1 commit

- **What it is** — Flutter/iOS app with four tabs for photos, videos, favorites and screenshots
- **Focus** — turning `photo_manager` assets into a grid without shipping a custom picker UI
- **Learning outcome** — gating asset queries on permission state and exposing albums as FutureProviders
- **Innovation** — Firebase init failure drops to mock data, so local browsing still works with no credentials configured
- **Build** — one-day build, 1 commit

## Screenshots / evidence

No captured visual surface — the repo carries generated app icons, no UI capture.

## Run

```sh
bash repro.sh
flutter pub get
flutter run
```

## Details

- `repro.sh` runs `flutter analyze` followed by `flutter test`
- Cloud dependencies are `cloud_firestore`, `firebase_storage` and `freezed`, though the local grid needs none of them
