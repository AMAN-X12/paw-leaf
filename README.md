# PawLeaf: pet and plant care diary

[![Flutter CI](https://github.com/USER/REPO/actions/workflows/flutter.yml/badge.svg)](https://github.com/USER/REPO/actions)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Riverpod](https://img.shields.io/badge/State-Riverpod-00A5CF)
![Drift](https://img.shields.io/badge/Local%20DB-Drift-6A1B9A)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase)

CS 442 Mobile Application Development, Fall 2026. Final project.
Author: YOUR NAME (student ID) | Store link / APK: (add) | Demo GIF: (add)

> One sentence pitch: PawLeaf helps pet and plant owners remember water, food and vet visits, and keep a photo diary in one app.

---

## 1. Requirements

**Problem.** Owners forget when a plant was last watered or when a pet needs its next vet visit, and the information is spread over notes, chats and photos.

**Target user.** A busy person with 2 to 10 pets and plants who wants one simple place for care tasks, notes and photos.

**Competitors** (edit if you prefer others): Planta (plants only, paid features), PictureThis (plant identification, not a care diary), 11pets (pets only).
PawLeaf covers pets AND plants in one app, works offline, and is free.

**Features built**
- Email and password login (Firebase Auth) with a router guard
- My Care list of pets and plants: add, edit, delete, search, favourite (Drift)
- Reminders: add, edit, delete, mark done, on/off switch (Drift)
- Home "Due today" list from the reminders (Drift)
- Care log with notes per pet or plant (Firestore)
- Photo timeline with the camera, compare two photos (camera + Drift)
- Discover: species care tips; dog breeds from a REST API with an offline cache (REST + Drift)
- Settings: sign out, fingerprint check, delete account with fingerprint confirmation (local_auth)

**One feature I chose NOT to build:** push notifications for reminders (the "Notify me" switch is saved but no alarm rings yet). Reason: it needs exact-alarm permissions and a notification service, and the time was better spent on tests and the offline cache.

---

## 2. Design

- Hand-drawn sketches were turned into screens first (Lab "Sketch to Screens"). Sketch photos next to the final screens are in `docs/screens/` (see section 4).
- Figma wireframe next to the final screen for two screens: add the two pairs here (what changed and why).
- Theme: Material 3, one seed colour, shared widgets (`AppCard`, `PrimaryButton`, `SectionTitle`) so every screen looks the same.

### Navigation map (GoRouter, 13 routes, 11 screens)

```
                 +-----------+
 logged out ---> |  /login   |  <---------- guard: any route redirects here when logged out
                 +-----+-----+
                       | log in / sign up
          +------------+-------------+-------------+
          v            v             v             v
       /home      /reminders     /discover     /settings        (bottom navigation bar)
          |            |             |
          |            v             v
          |      /reminders/new   /discover/:speciesId  (Species care tips)
          |      /reminders/:id   (edit)
          v
   /items/new  (Add pet or plant)
   /items/:id  (Detail) --> /items/:id/edit
                       |--> /items/:id/log     (Care log, Firestore)
                       '--> /items/:id/photos  (Photo timeline, camera)
```

The login guard is the `redirect:` in `lib/app/router.dart`: a logged-out user can only see `/login`; a logged-in user who opens `/login` is sent to `/home`. `refreshListenable` re-checks it when the user logs in or out.

### State management: Riverpod
1. Providers work directly with the Drift and Firestore streams (`StreamProvider`), so screens update by themselves.
2. Providers can be overridden with fakes, which makes widget tests short.

---

## 3. Architecture and data flow

Clean Architecture, kept simple: `data`, `domain`, `presentation`, with **get_it** for dependency injection.

```
lib/
  app/            theme, router (login guard), service_locator.dart (get_it)
  domain/         entities.dart, breed.dart (Freezed), repositories.dart (interfaces), usecases/
  data/           app_database.dart (Drift), *_repository.dart (implementations),
                  breeds_api.dart (REST), auth_service.dart, biometric_service.dart, sample_data.dart
  presentation/   screens/ (one file per screen), widgets/ (shared), providers/ (Riverpod)
test/             unit, repository, use case and widget tests
tool/             coverage_summary.dart
```

**How one piece of data travels (dog breeds):**

| Screen | Notifier / provider | Use case | Repository | Data source |
|---|---|---|---|---|
| Discover screen | `breedsProvider`, `refreshBreedsProvider` (Riverpod) | `RefreshBreeds` | `BreedsRepository` (interface) -> `BreedsRepositoryImpl` | Dog CEO REST API, saved into Drift |

The screen only reads Drift. `refresh()` copies the web data into Drift in the background. If the web call fails the saved list stays and an "Offline" banner shows.

Other data: pets and plants and reminders and photos: Drift. Care log: Firestore (`users/{uid}/careLog`). Species care tips: bundled reference data.

---

## 4. Screens (Lab: From Hand-Drawn Sketches to Working Screens)

Level reached: **Gold** (11 screens).

| # | Screen | Route | Template shape | Sketch | Final screen |
|---|---|---|---|---|---|
| 1 | Login / Sign up | `/login` | FORM | `docs/sketches/login.jpg` | `docs/screens/login.png` |
| 2 | Home (My Care) | `/home` | LIST | `docs/sketches/home.jpg` | `docs/screens/home.png` |
| 3 | Add / Edit pet or plant | `/items/new`, `/items/:id/edit` | FORM | (add) | (add) |
| 4 | Item Detail | `/items/:id` | DETAIL | (add) | (add) |
| 5 | Care Log | `/items/:id/log` | LIST | (add) | (add) |
| 6 | Photo Timeline | `/items/:id/photos` | GRID | (add) | (add) |
| 7 | Reminders | `/reminders` | LIST | (add) | (add) |
| 8 | Add / Edit Reminder | `/reminders/new`, `/reminders/:id` | FORM | (add) | (add) |
| 9 | Discover (search / filter) | `/discover` | SEARCH + LIST | (add) | (add) |
| 10 | Species Care Tips | `/discover/:speciesId` | DETAIL | (add) | (add) |
| 11 | Settings | `/settings` | LIST | (add) | (add) |

### Feature map (which feature plugs into which screen)

| Screen | Feature | Where in code |
|---|---|---|
| Login | Firebase Auth, router guard | `auth_service.dart`, `router.dart` |
| Home, Add, Detail | Drift database | `care_items_repository.dart` |
| Reminders, Add reminder, Home "Due today" | Drift database | `reminders_repository.dart` |
| Care Log | Firestore | `care_log_repository.dart`, `firestore.rules` |
| Discover | REST API + Drift offline cache | `breeds_api.dart`, `breeds_repository.dart` |
| Photo Timeline | Camera (`image_picker`) + Drift | `photo_timeline_screen.dart`, `photos_repository.dart` |
| Settings | Biometrics (`local_auth`), sign out, delete account | `biometric_service.dart` |

---

## 5. Events (Lab: Make Your Screens Respond)

Level reached: **Gold**. The list lives in ONE place (repository behind a Riverpod provider); screens read it with `ref.watch`. No empty `() {}` handlers.

### Event Map

| Screen | What the user does | What the app does | Done |
|---|---|---|---|
| Login | Taps Log in with empty fields | Shows "Please enter email and password" | ☑ |
| Login | Enters a bad email or a password under 6 characters | Shows a message, stays on screen | ☑ |
| Login | Logs in with a wrong password | Shows "Wrong email or password" | ☑ |
| Login | Logs in correctly | Guard sends the user to Home | ☑ |
| Login | Switches Log in / Sign up | Changes the form and the button label | ☑ |
| Login | Taps Forgot password | Sends a reset email (needs the email typed first) | ☑ |
| Home | Taps a card | Opens Detail for THAT item (`/items/:id`) | ☑ |
| Home | Taps the + button | Opens Add | ☑ |
| Home | Types in search / taps a filter chip | Filters the list | ☑ |
| Home | Taps the heart | Marks / unmarks favourite | ☑ |
| Home | Ticks a "Due today" task | Marks the reminder done, it leaves the list | ☑ |
| Home | List is empty | Shows an empty-state message | ☑ |
| Add | Taps Save with an empty name | Shows a red message, stays | ☑ |
| Add | Taps Save with valid data | Saves to Drift, shows "Saved", goes back, Home shows it | ☑ |
| Detail | Taps edit | Opens the form filled with the item | ☑ |
| Detail | Taps delete | Asks "Delete?", then removes and goes back | ☑ |
| Detail | Opens an id that does not exist | Shows "Item not found" | ☑ |
| Care Log | Taps Water / Feed / Note | Saves an entry to Firestore, shows "logged" | ☑ |
| Care Log | Taps a filter chip | Shows only that category | ☑ |
| Care Log | Text empty or longer than 80 characters | Refused with a message (same rule as Firestore rules) | ☑ |
| Photo Timeline | Taps the camera button | Opens camera, saves the photo in Drift | ☑ |
| Photo Timeline | Cancels the camera | Shows "You cancelled" (not an error) | ☑ |
| Photo Timeline | Selects two photos | Compare view shows both | ☑ |
| Reminders | Taps Done on an overdue reminder | Marks done, shows a message | ☑ |
| Reminders | Flips the switch | Saves on/off | ☑ |
| Reminders | Taps the Done tab | Shows completed reminders | ☑ |
| Add Reminder | Saves with an empty title | Shows a red message | ☑ |
| Add Reminder | Saves, then edits, then deletes (with dialog) | Drift updated each time | ☑ |
| Discover | Types a word / taps a category | Filters plants, cats and dogs | ☑ |
| Discover | Opens the screen with no internet | Shows saved breeds and an "Offline" banner | ☑ |
| Settings | Taps Check fingerprint | Fingerprint dialog, then "Verified" or "Not recognised" | ☑ |
| Settings | Taps Sign out | Firebase sign out, guard shows Login | ☑ |
| Settings | Taps Delete account | Dialog, then fingerprint, then Firebase delete | ☑ |

### Layout checklist (tested at 360, 600 and 1000 px)

| Rule | Status |
|---|---|
| Same AppBar style on every screen, back arrow where needed | ☑ |
| Spacing uses a small set of sizes | ☑ |
| Text uses theme styles | ☑ |
| No overflow stripes at 360 / 600 / 1000 | ☑ (check again before you submit) |
| Forms scroll (ListView) so the keyboard never hides a field | ☑ |
| Buttons and tiles are about 48 px high | ☑ |
| Same job uses the same widget (`AppCard`, `PrimaryButton`) | ☑ |
| Lists have an empty state, loading shows a progress indicator | ☑ |

Before / after screenshots at 360 px and 1000 px for two screens: `docs/layout/` (add).

---

## 6. Data (Lab: Connect Your Data, Week 12 Drift and Firestore)

**Chosen data path:** Mixed. Path A (Drift) is the main path, plus Path B (Firestore) for the care log and Path C (REST) for the dog breeds.

### Data Map

| Screen | Data it shows or changes | Source | Operations | Status |
|---|---|---|---|---|
| Login | Account | Firebase Auth | Sign in, sign up, reset, sign out, delete | Done |
| Home | List of pets and plants, "Due today" | Drift | Read | Done |
| Add / Edit | Name, type, species, notes, dates | Drift | Add, Update | Done |
| Detail | One pet or plant | Drift | Read, Delete | Done |
| Reminders | Schedule, done, on/off | Drift | Read, Update, Delete | Done |
| Add / Edit Reminder | Reminder fields | Drift | Add, Update, Delete | Done |
| Care Log | Entries per item | Firestore | Read (live), Add | Done |
| Photo Timeline | Pictures and dates | Drift (bytes) | Read, Add | Done |
| Discover | Dog breeds | REST API cached in Drift | Read, refresh | Done |
| Discover / Species Care | Plant and cat tips | Bundled reference data | Read | Static content |
| Settings | Email, fingerprint | Firebase Auth, local_auth | Read | Done |

### Drift (local database)
- Tables: `CareItemRows`, `BreedRows`, `ReminderRows`, `PhotoRows` in `lib/data/app_database.dart`. `schemaVersion = 3` with a migration from 1 and 2.
- Repositories (`*_repository.dart`) are the ONLY files that know Drift. Screens use the interfaces in `lib/domain/repositories.dart`.
- Generated code: `dart run build_runner build --delete-conflicting-outputs`.
- Data survives a restart (checked: add item, kill app, reopen).
- Web needs `sqlite3.wasm` and `drift_worker.js` in `web/`; the demo runs on an Android phone, where nothing extra is needed.

### Firestore (cloud)
- Path `users/{uid}/careLog/{entryId}`. Rules in `firestore.rules`: only the signed-in owner can read or write; title must be a string of 1 to 80 characters.
- The screen listens to a stream (`snapshots()`), so it updates live (like Drift `watch()`).
- Operations: add (`+`), read (stream, filtered by `itemId` with `where`), sorted in Dart so no composite index is needed.
- Why the rules matter even though the app looks correct: the app can be bypassed (anyone can call Firestore directly), the rules run on the server.
- Firestore works offline with its own cache: add an entry in airplane mode, it appears at once and syncs later.

### REST API and offline cache (Week 12 Part B pattern)
- API: Dog CEO `https://dog.ceo/api/breeds/list/all` (no key needed). Freezed model `Breed`.
- Pattern: the screen reads Drift only; a separate sync step (`refresh()`) copies the web data into Drift. First run: list fills after the call. Later runs: list is instant, refresh runs in the background. Offline: saved list + "Offline" banner. Search is a local filter, not a web call.
- Errors turn into plain messages: timeout, no connection, bad data.

### B3: the three lines about my project
1. The list that comes from the web is the dog breeds in Discover.
2. The table that holds its saved copy is `BreedRows`.
3. With no internet the user still sees the saved breeds and an "Offline" banner; nothing breaks.

### Week 12 Part D: short answers
- **One getter per column:** the getter name is the column name, its type and rules define the column; Drift generates the data class, the companion and the SQL.
- **`(update(t)..where((x) => x.id.equals(id))).write(...)`:** `..` calls a method but keeps the object, `where` chooses WHICH rows, `x` stands for the table. Without `where` EVERY row changes.
- **`part 'app_database.g.dart'`:** joins the file to the generated one so the class can extend `_$AppDatabase`.
- **SQLite is a database, not a spreadsheet:** it enforces types and rules, runs SQL queries and supports transactions.
- **JSON:** benefits: readable, universal, good for small storage and moving data. Limits: no queries, types or migrations. Use a database to search, update and keep lots of data.
- **Do all phones have SQLite?** Android and iOS contain it; Flutter apps bundle their own copy. The web needs `sqlite3.wasm` + `drift_worker.js` (stored in IndexedDB).

### Loading, error and empty states
Loading: progress indicator. Error: readable message (never a raw exception). Empty: "Nothing here yet" style message. Write failed: SnackBar "Could not save" and the form stays open.

### Not done yet / known limits
- Push notifications for reminders (switch is saved, no alarm).
- Care log is not cached for a first-ever offline start (Firestore cache needs one online visit).
- Photos are stored as bytes in the database; a very large number of photos would need file storage.
- Favourites are kept in memory only.

---

## 7. Hardware (Week 13)

| Feature | Package | Where | Notes |
|---|---|---|---|
| Camera | `image_picker` | Photo Timeline | Cancel shows "You cancelled" (not an error). On Edge it opens a file chooser. Picture is resized (1280 px, quality 70) and saved in Drift. |
| Biometrics | `local_auth` | Settings | Fingerprint check, and confirmation before deleting the account. "Not recognised" is a normal answer. |

Android setup used: `USE_BIOMETRIC` and `INTERNET` permissions, `MainActivity : FlutterFragmentActivity()`, `minSdk 24`, stop and re-run after editing Manifest or Kotlin files (hot reload does not apply them).
Browsers have no biometrics: the app skips the check on web so the demo does not block.

Common setup errors and fixes (from the check sheet): Samsung Auto Blocker greyed USB debugging (turn it off), `uiUnavailable` (use `FlutterFragmentActivity`), Gradle lock timeout (`gradlew --stop`), "Could not close incremental caches" (project and pub cache on different drives: `kotlin.incremental=false`), phone not listed (data cable, accept the prompt).

---

## 8. Quality evidence

### Tests (Week 15)
Each test fakes ONE layer. Everything above it is real. No phone, no internet, no real database in the tests.

| Layer | Test file | What is faked |
|---|---|---|
| Model / entity (first tests: `test`, `group`, `setUp`, `expect`) | `entities_test.dart` | nothing (JSON typed by hand) |
| Repository | `breeds_repository_test.dart` | data sources: mocktail fake API (`when`, `thenAnswer`, `thenThrow`, `verify`) and a hand-made fake cache (a list instead of a database) |
| Use cases | `usecases_test.dart` | the repository below: mocktail mock or a hand-made fake; `verifyNever` proves nothing is saved when the input is wrong |
| Notifier / provider | `notifier_test.dart` | `ProviderContainer` with `overrideWithValue(mock repository)`; checks the sequence of states (loading, then data) |
| Widget | `widgets_test.dart` | `ProviderScope` overrides + `MaterialApp`; `pump`, `find`, `tap`, `findsOneWidget` |

Examples of what is checked: a slow server gives `false` and the saved list is untouched (`thenThrow(TimeoutException)`); an empty title throws and the repository is never called (`verifyNever`); Reminders shows a spinner, then the reminder (`Completer` + `pump`); Discover offline shows the saved breed and the banner.

Number of tests: (paste from `flutter test`): unit ___ , widget 4 , integration 0.

```
flutter test --coverage
dart run tool/coverage_summary.dart
```

Coverage table (paste the output; generated `*.g.dart` and `*.freezed.dart` are excluded):

```
(paste here)   TOTAL ___ %   (target: 60% or more)
```

One red line I looked at: (file:line, why it is not tested, and whether it matters).

Coverage is a map, not a score: 100% does not mean no bugs. A red line is a question: is that path important? The repository, use cases and notifier are tested first; the Drift and Firestore data sources are never used in tests (they are faked).

### CI
GitHub Actions (`.github/workflows/flutter.yml`): `pub get`, `build_runner`, `analyze`, `test --coverage`. Badge at the top. Tags: `milestone-3`, `milestone-4`.

### Accessibility
Found with Accessibility Scanner on the phone: the Log in / Sign up switch was a plain `GestureDetector`, so a screen reader did not announce a button. Fixed with `Semantics(button: true, selected: ..., label: ...)`. Icon-only buttons got `tooltip:`, photos got `semanticLabel`.  Screenshot: `docs/a11y.png` (add).

### Release
- Signed release bundle: `flutter build appbundle --release` -> `build/app/outputs/bundle/release/app-release.aab`; APK: `flutter build apk --release`.
- Signing uses `android/key.properties` and a `.jks` file that are **NOT in the repository** (listed in `.gitignore`).
- Release pack for the instructor: `.aab`, app icon, 2 to 4 phone screenshots, short and long description (add to `docs/release/`).

---

## 9. Security rules I followed
- No keystore, `key.properties`, API keys, `.env` or service-account files are committed (`git status` checked).
- `firebase_options.dart` is committed on purpose (not a secret; Firestore rules protect the data).
- The REST API used needs no key. If a key is ever needed: `--dart-define=API_KEY=...`, never typed into a file.
- Firestore rules: users can only touch their own documents.

---

## 10. How to run

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutterfire configure --project=YOUR_PROJECT_ID --platforms=android,web   # creates firebase_options.dart
flutter devices
flutter run -d <device id>
```
Firebase console: enable Email/Password sign-in, create Firestore, publish `firestore.rules`.
Release: see section 8.

---

## 11. What I learned
- **One thing that went wrong:** the first version of the data layer did not compile because of a typo in a generated class name (`CareItemsRowsCompanion`). I fixed it with `flutter analyze`, and now CI runs analyze and tests on every push so a typo like that is caught at once.
- **What I would change:** move the reminders to real notifications and cache the care log in Drift too.
- Repositories and interfaces made it easy to change the data source and to test with fakes.

## 12. Honest use of AI
AI tools were used as a learning aid for explanations and code review. I can explain every line I submit, especially the repositories, the router guard and the tests.
