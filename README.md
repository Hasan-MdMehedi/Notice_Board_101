# Notice 101

A small, calm notice board for students, on a single screen.
Unread notices stand out, tapping a notice opens it **in place** and marks it
read straight away, and a failed save rolls back kindly with a Retry snackbar.

English + বাংলা · Light + Dark · Mock API only (no real keys)

---

## How to run

Requirements: latest stable Flutter (Dart 3.8+).

```bash
# 1. Generate the platform folders (only the first time; existing files are kept)
flutter create . --platforms=android,ios --project-name notice_101

# 2. Get packages
flutter pub get

# 3. Generate Riverpod / freezed / json code
dart run build_runner build --delete-conflicting-outputs

# 4. Run
flutter run
```

Checks:

```bash
dart format .
flutter analyze
flutter test
```

> If `flutter pub get` reports a version conflict (package versions move fast),
> run `flutter pub upgrade --major-versions` and generate the code again.

---

## How to see every state

| State | How to see it |
|---|---|
| **Loading** | Start the app. Every `GET /notices` takes **5 seconds**, so the skeleton stays on screen. |
| **Empty** | In `lib/features/notices/data/mock/mock_notice_server.dart`, comment out the `'notices': ...` line and uncomment `// 'notices': <Object>[],` (marked `EMPTY STATE TEST`). Or: ⋮ menu → *Empty response* → pull to refresh. |
| **Error** | Turn on airplane mode / turn off Wi‑Fi and start the app (or use ⋮ → *Fail next load* → *Reload from scratch*). Turn the internet back on and tap **Retry**. |
| **Save failed (rollback)** | ⋮ menu → *Fail next save*, then open an unread notice (or tap *Mark all read*). It becomes unread again and a snackbar offers **Retry**. |
| **All caught up** | Select the *Unread* chip and open/mark all notices. |

The debug switches are only in debug builds. They make the **next** request
fail once. Nothing fails at random.

---

## Features

**Must have**
- Notices fetched through a repository from a mock API (Dio + custom mock adapter, local JSON, 5 s delay).
- All / Unread filter chips, unread count badge, pull to refresh, skeletons.
- Tap a notice → it expands in place (no detail screen) and is marked read instantly; the badge counts down at once.
- Optimistic *mark as read* and *Mark all read*, both with rollback + Retry snackbar. Double taps are ignored.
- Read state survives an app restart (SharedPreferences).
- Loading, Empty, Error (with Retry) and "You're all caught up" states.
- English and Bangla with easy_localization (no hard-coded user text). Bangla digits in counts and times.
- Light and dark mode; colours and spacing come from the theme.

**Bonus (all three done, kept small)**
- Category filter chips (Classes / Exams / General).
- Swipe a notice to mark read/unread, with Undo.
- Attachment chip when a notice has a link.

---

## Project structure

```
lib/
├── main.dart                 # init + ProviderScope (plugs the data layer into the domain)
├── app.dart                  # MaterialApp.router, themes, locales
├── core/
│   ├── debug/                # fail-once switches for the mock API
│   ├── router/               # go_router
│   ├── storage/              # SharedPreferences provider
│   ├── theme/                # palette, AppSpacing extension, theme mode
│   └── utils/                # relative time + Bangla digits
└── features/notices/
    ├── domain/               # Notice model, NoticeRepository interface, NoticeException
    ├── data/
    │   ├── mock/             # MockNoticeServer (fake backend) + MockNoticeAdapter (Dio)
    │   ├── models/           # NoticeDto (JSON shape)
    │   ├── datasources/      # remote (Dio) + local (read flags)
    │   └── repositories/     # NoticeRepositoryImpl
    └── presentation/
        ├── controllers/      # NoticesController, filters, expanded id
        ├── notice_actions.dart  # user actions + snackbars in one place
        ├── screens/
        └── widgets/
```

**Dependency rule:** `presentation → domain ← data`.
Screens and widgets never import `data/`. The presentation layer only knows
`noticeRepositoryProvider` (domain). `main.dart` overrides it with the real
implementation from the data layer.

### Mock API

| Call | Returns |
|---|---|
| `GET /notices` | `200 { server_time, notices: [...] }` |
| `GET /notices?filter=unread` | same shape, only `is_read: false` |
| `POST /notices/{id}/read` | `200 { id, is_read: true }` |
| `POST /notices/read-all` | `200 { updated: <count> }` |
| `POST /notices/{id}/unread` | `200 { id, is_read: false }` *(added for the swipe bonus)* |

`MockNoticeAdapter` is a Dio `HttpClientAdapter`. The app calls Dio like a real
API; the adapter answers from `MockNoticeServer`, which keeps read flags in
memory, so the next GET returns the new state.

---

## Key decisions

1. **Dio mock adapter instead of a fake repository.** The real repository,
   DTO parsing and error mapping all run. Going live later = remove one adapter.
2. **Optimistic updates live in one controller.** `NoticesController` updates
   the list first, saves second, and rolls back on failure. It returns
   `true/false`, and `NoticeActions` shows the snackbar. Easy to unit test.
3. **Double-tap guard.** A save already running for the same notice and same
   value is ignored; *Mark all read* has its own in-flight flag and is disabled
   when nothing is unread. An *opposite* change (Undo) is still allowed.
4. **One fetch, filter on the device.** The badge needs the full list anyway,
   so chips filter locally and switching tabs is instant (no 5 s wait each time).
   The `?filter=unread` endpoint still exists in the mock API.
5. **The open notice stays visible in the Unread tab.** Otherwise opening it
   would mark it read and make it vanish while you are reading it.
6. **Read state on the device.** After a successful save the repository stores
   the flag in SharedPreferences and applies saved flags on top of server data.
   The mock server forgets on restart; the app does not.
7. **No raw errors.** Every failure becomes `NoticeException(offline | server)`
   and the UI shows a translated, friendly message.
8. **Times.** The starter data only has `published_at: "09:45:00"`. I added a
   `days_ago` field to the JSON; the mock server turns both into a real
   timestamp so the UI can show "2 h ago", "Yesterday", "Mon".
9. **"Offline" is real.** The adapter checks connectivity (connectivity_plus),
   so turning off the internet really shows the error state, as the brief asks.
10. **Riverpod auto-retry is off** (`ProviderScope(retry: ...)`) so the error
    view with its own Retry button is shown instead of silent retries.
11. **Unread without colour:** bold title, a "New" text label with a dot and a
    tinted border; read notices are regular weight and faded. Screen readers
    hear "Unread"/"Read" and "Tap to open".

## What I cut

- Pagination / infinite scroll (12 notices don't need it).
- Real push notifications and a real backend.
- Golden tests and full widget tests for the screen (unit tests cover the
  optimistic/rollback logic and the mock API instead).
- A shimmer package — the skeleton is a simple pulsing animation.

## With more time

- Offline cache of the whole list (show last notices instantly, then refresh).
- Queue failed saves and retry them automatically when back online.
- Widget tests for each state + golden tests in light/dark and en/bn.
- Search, and "notice opened" analytics.
- Bundle a Bangla font (Noto Sans Bengali) for identical rendering on every device.

---

## Tests

```bash
flutter test
```

- `test/notices_controller_test.dart` — optimistic update, rollback, double tap, mark all read.
- `test/mock_notice_server_test.dart` — every endpoint + read state is remembered.
- `test/widget_test.dart` — error view shows text and Retry works.

## Screenshots & recording

All taken on one phone, saved in `docs/screenshots/`:

| Notices | Opened in place | Save failed (rollback) |
|---|---|---|
| ![](docs/screenshots/1_notices.png) | ![](docs/screenshots/2_opened.png) | ![](docs/screenshots/3_rollback.png) |

| Loading | Empty | Error | All caught up | Dark + Bangla |
|---|---|---|---|---|
| ![](docs/screenshots/4_loading.png) | ![](docs/screenshots/5_empty.png) | ![](docs/screenshots/6_error.png) | ![](docs/screenshots/7_caught_up.png) | ![](docs/screenshots/8_dark_bn.png) |

30-second screen recording: [`docs/demo.mp4`](docs/demo.mp4)

## AI usage log

All prompts, one by one: [AI_PROMPTS.md](AI_PROMPTS.md)
