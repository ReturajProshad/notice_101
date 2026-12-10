# Notice 101

A calm, single-screen notice board for students, built in Flutter. Unread notices stand out, tapping one opens it in place and marks it read at once, and a failed save rolls back kindly with a Retry.

<p>
  <img src="docs/screenshots/02_notices.png" width="200" alt="Notices list">
  <img src="docs/screenshots/03_notice_opened.png" width="200" alt="Notice opened in place">
  <img src="docs/screenshots/04_save_failed_rollback.png" width="200" alt="Save failed, rolled back with Retry">
  <img src="docs/screenshots/10_dark_mode.png" width="200" alt="Dark mode">
</p>

**Demo:** [30-second screen recording](docs/notice101_demo.mp4) · [all screenshots](#screenshots)

## How to run

The Flutter version is pinned with [FVM](https://fvm.app) in `.fvmrc` (Flutter **3.50.2**, Dart **3.14.2**).

```bash
fvm install            # installs the pinned Flutter
fvm flutter pub get
fvm flutter run        # Android emulator or device
```

Without FVM, use Flutter 3.50.2 and drop the `fvm` prefix. In VS Code, `.vscode/settings.json` points the Dart extension at the FVM SDK, so F5 just works.

Checks:

```bash
fvm flutter analyze    # no issues
fvm dart format .      # no changes
fvm flutter test       # 69 tests
```

Generated files (`*.g.dart`, `*.freezed.dart`, `locale_keys.g.dart`) are committed, so the app runs without codegen. To regenerate them:

```bash
fvm dart run build_runner build -d
fvm dart run easy_localization:generate -S assets/translations -f keys -o locale_keys.g.dart -O lib/core/l10n
python tool/generate_app_icon.py   # app icons, needs Pillow
```

### Trying every state

| State | How |
| --- | --- |
| Loading | Automatic: the mock API answers `GET /notices` after 5 s, with skeletons on screen. |
| Empty | Uncomment `notices = [];` under `EMPTY STATE DEMO` in [`notices_mock_api.dart`](lib/features/notices/data/mock/notices_mock_api.dart), then restart. |
| Error | Turn the internet off and launch the app. Turn it back on and tap **Retry**. The mock adapter does a real DNS lookup, so "offline" is real. |
| Save failed (rollback) | Bug icon in the app bar (debug builds only) → **Fail the next save**, then open an unread notice. |
| Failed refresh | Bug icon → **Refresh with a failed load**: the list stays, and a snackbar offers Retry. |
| Read state survives restart | Read a few notices, kill the app and open it again. |

The debug switches fail exactly once. There are no random errors.

## What's in it

**Must have**
- Notices load through a repository from a mock API (Dio with a mock adapter, 5 s delay).
- All / Unread filter chips with a live unread count badge. Pull to refresh.
- Tapping a notice expands it in place and marks it read optimistically. The badge counts down at once.
- **Mark all read**, also optimistic. Both roll back if the save fails, with "Couldn't mark as read · Retry" and no raw error.
- Double taps never send a second save.
- Read state survives an app restart (`shared_preferences`).
- Loading (skeletons), Empty, Error and "You're all caught up" views.
- English and Bangla (easy_localization, including Bangla digits). Light and dark mode.

**Bonus**
- Category filter chips (Exams, Classes, General), combinable with All / Unread.
- Swipe either way to mark read or unread, with Undo.
- Attachment indicator, plus a chip with the file name when the notice is open.

**Extras:** a custom app icon in the brief's palette, a responsive layout (content stays at most 640 px wide on tablets), a hand-built shimmer that respects reduced motion, and screen-reader labels ("New", the unread count, and swipe as an accessibility action).

## Architecture

Feature-first clean architecture. Screens never import the data layer.

```
lib/
  app/                     MaterialApp.router, GoRouter (in a Riverpod provider)
  core/                    theme tokens, l10n, Dio factory + MockHttpAdapter,
                           storage, debug switches, shared widgets (shimmer, states, snackbar)
  features/notices/
    domain/                entities (freezed), NoticeFailure, NoticeRepository, use cases
    data/                  DTOs (freezed + json), mapper, remote + local sources,
                           NoticesMockApi, NoticeRepositoryImpl
    di/                    composition root: the only non-data file that imports data
    presentation/          controllers (@riverpod), page, widgets, formatters
```

The flow of a read: `NoticeCard` tap → `NoticesController.markAsRead` (flips state first) → `MarkNoticeAsRead` use case → `NoticeRepository` → Dio → `MockHttpAdapter` → `NoticesMockApi`. On success, the repository also saves the choice on the device. On a `NoticeFailure`, the controller rolls back and the page shows the snackbar.

## Key decisions

**Mock backend**
- The whole Dio pipeline runs for real. Only the last hop is faked: a generic `MockHttpAdapter` in `core` (latency, offline check, fail-once switches) hands requests to `NoticesMockApi` in the feature's data layer. Swapping in a real API means removing one adapter.
- Latency: `GET` waits 5 s, as the brief's States section asks. Saves wait 800 ms, so the optimistic update and the rollback are both visible.
- The brief's mock data has times only ("09:45:00"), but the UI shows "2 h ago" and "Yesterday". The JSON stores full timestamps plus a `seed_time`, and the mock shifts everything to "now", so ages always look fresh. Relative time is measured from the server's `server_time`, not the phone's clock.
- 7 notices were added to reach the brief's 12, all in English and Bangla, 3 with attachments.
- Mark unread (for the swipe bonus) is `DELETE /notices/{id}/read`, next to the brief's `POST`.

**Read state**
- The device stores both read and unread choices, and its choice wins over the server's. The mock server forgets everything on restart, so this is what makes "survives a restart" true in both directions.
- If the server accepted a change but the local write fails, the failure is logged, not rolled back: the change really happened.

**Optimistic updates**
- The state flips first; the save follows. On failure, only the affected notices flip back.
- Rollback applies to the *latest* state, not a snapshot, so one failed save never undoes another notice read in the meantime (unit tested).
- Double-tap guard: an in-flight set per notice and a flag for Mark all read, kept in the controller. Buttons stay enabled, so nothing flickers, but only one request goes out (unit tested).
- Undo appears only after a swipe's save succeeds. A failed save shows Retry instead, because undoing something that never happened would be a lie.
- Riverpod 3's automatic retry is turned off, so errors and Retry stay in the user's hands.

**Filtering and UX**
- Filters run on the device over the loaded feed, so switching chips is instant instead of another 5 s load. The repository still supports `?filter=unread` for a real API.
- In the Unread view, a notice you just opened stays until you close it, rather than vanishing under your finger.
- Unread doesn't rely on colour alone: bold title, a "New" label with a dot, and read cards fade back.
- A failed pull to refresh keeps the list and says so in a snackbar. An empty first load shows the full error screen.
- Snackbars with an action (Retry, Undo) close after 6 s. Flutter now keeps such snackbars until tapped, which left a stale Undo, in the old language, on screen.

**Stack**
- flutter_riverpod 3 with riverpod_annotation codegen, go_router, dio, freezed 4, easy_localization, shared_preferences. No shimmer, connectivity or icon packages: the shimmer is about 60 lines, the offline check is one DNS lookup, and the icon comes from a small script.
- GoRouter lives in a Riverpod provider. There's one route today, but redirects that read app state (auth, deep links to a notice) can be added without restructuring, and tests can override it.
- easy_localization was required by the brief. The generated `LocaleKeys` make every string key type-checked. All text uses `context.tr(...)`; plain `.tr()` doesn't rebuild when the language changes (a test guards this).
- Flutter 3.50 deprecates `package:flutter/material.dart`, so the app imports `material_ui`. Its localizations are a separate type, so the app registers `material_ui`'s delegates for Bangla (regression test in `test/app/app_locale_test.dart`).
- Colours and spacing come from the theme: a `ColorScheme` per brightness, built from the brief's palette, plus an `AppSpacing` theme extension.

**Testing**
- 69 tests: mock API, repository (real Dio with the mock adapter), relative time, controller (optimistic updates, rollback, double taps, filters), and widget tests for every screen and interaction in English and Bangla.
- Every screen was also checked on an Android emulator in light, dark, English and Bangla. That's where two bugs that tests hadn't caught showed up: an unreadable selected category chip, and the snackbar that never closed. Both now have regression tests that fail on the old code.

## What I cut

- **Opening attachments.** It would need `url_launcher`; the chip copies the link instead.
- **Full error screen from the "failed load" debug switch while notices are on screen.** Riverpod keeps the previous data on reload, and keeping the list is the kinder behaviour anyway. The full error screen is shown by launching offline, as the brief describes.
- **iOS run.** The iOS project is set up (Bangla in `CFBundleLocalizations`, icons), but I only ran the app on Android; I had no Mac.
- **Release setup.** The application ID is still `com.example.notice_101`, with no flavors or signing.
- **Per-category unread counts.** The badge is the total, which answers "how much is waiting for me".

## What I'd do with more time

- An offline queue: keep a failed save and send it when the connection returns, instead of rolling back.
- `integration_test` flows and golden tests for both themes and languages, run in CI (analyze, format, test) on every push.
- Open attachments with `url_launcher`; deep links (`/notices/:id`) that open a notice in place.
- Pagination and a real API behind the same repository.
- A full TalkBack / VoiceOver pass and large-text checks.
- Proper app ID, flavors and release signing.

## Screenshots

All taken on one Android phone emulator (1080 × 2424).

| | | | |
| --- | --- | --- | --- |
| ![Splash](docs/screenshots/00_splash.png) Splash | ![Loading](docs/screenshots/01_loading.png) Loading | ![Notices](docs/screenshots/02_notices.png) Notices | ![Opened](docs/screenshots/03_notice_opened.png) Notice opened |
| ![Rollback](docs/screenshots/04_save_failed_rollback.png) Save failed (rollback) | ![Unread](docs/screenshots/05_unread_filter.png) Unread filter | ![Caught up](docs/screenshots/06_all_caught_up.png) All caught up | ![Category](docs/screenshots/07_category_filter.png) Category filter |
| ![Swipe](docs/screenshots/08_swipe.png) Swipe | ![Undo](docs/screenshots/09_swipe_undo.png) Swipe Undo | ![Dark](docs/screenshots/10_dark_mode.png) Dark mode | ![Bangla](docs/screenshots/11_bangla.png) Bangla |
| ![Error](docs/screenshots/12_error_offline.png) Error (offline) | ![Empty](docs/screenshots/13_empty.png) Empty | | |

## AI usage

I built this with Claude Code as a pair programmer. I set the direction and the rules (clean architecture, FVM, only needed packages, short doc comments, testing every screen on the emulator), reviewed every phase, and made every commit myself.

**Every prompt, one by one: [AI_PROMPTS.md](AI_PROMPTS.md)**
