# Demo + questions cheat sheet (10 min)

**Pitch:** PawLeaf helps pet and plant owners keep care tasks, a care log and photos in one app.

**Demo story:** 1) sign up / log in (show wrong password error) -> 2) add a pet (Drift) -> 3) open it, log "Water" in
Care log -> open Firebase console, show the document -> 4) Photo timeline: take a photo (camera) ->
5) Discover > Dogs: breeds load; turn on AIRPLANE MODE, reopen Discover: saved breeds + "Offline" banner ->
6) Settings > Delete account: fingerprint dialog (cancel it!).

**Navigation map:** Login -> [My Care | Reminders | Discover | Settings] (bottom bar)
My Care -> Add item, Item detail -> Edit, Care log, Photos. Reminders -> Add reminder. Discover -> Species care.
Guard: logged-out user is redirected to /login.

**Data flow (one diagram):** Discover screen -> breedsProvider (Riverpod) -> BreedsRepository -> Dog CEO API -> saved in Drift -> screen reads Drift.

**Likely questions**
- Why Riverpod? Less code than BLoC, providers work with streams (Drift/Firestore), easy to override in tests.
- What if the network drops? refresh() returns false, screen keeps showing Drift data + offline banner.
- Where is the key stored? No API key is used (dog.ceo is open); firebase_options.dart is not a secret, Firestore rules protect the data.
- Why do rules matter? App code can be bypassed; rules run on the server (only your uid, title 1..80 chars).
- What would break with 10,000 users? Firestore reads cost; the full breed list is loaded at once (add paging).
- One lesson: the first version did not compile (typo CareItemsRowsCompanion); tests + analyze catch this.

**Extra evidence to show (1 minute):** coverage table + green CI badge + tags milestone-3/4; accessibility: Login switch had no
button semantics, fixed with `Semantics`, icon buttons got tooltips (screenshot from Accessibility Scanner);
signed `app-release.aab`; `git status` shows no keystore.
