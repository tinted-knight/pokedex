# Pokédex

[Español](README_es.md)

A Flutter Pokédex client for mobile and Web, using PokéAPI.

## Run locally

Requires Flutter **3.47.9** (or FVM using `.fvmrc`). No API keys or environment configuration needed. Internet is required to install dependencies and load data for the first time.

```bash
flutter pub get
flutter run -d chrome  # Web
flutter run           # Mobile: select a connected device or emulator
```

With FVM, use `fvm flutter` instead of `flutter` after running `fvm install`.

## 1. Architecture and scalability

Widgets render the UI, Cubits manage logic and state, and the repository hides API and cache access. Mobile and Web share these layers.

Use cases can be added when business workflows grow; currently they would only forward repository calls.

UI models wrap private DTOs and expose presentation values as needed instead of copying every field. This hides DTOs from widgets, though the wrappers remain coupled to them. Separation is partial for now; completing it is a production follow-up.

Hive fits this key-value cache without the relational queries or joins that would justify SQLite. It can also serve production needs with suitable cache policies.

## 2. Trade-offs within the one-day timebox

- **Testing:** focused coverage of cache logic and layout changes; browser navigation needs more testing.
- **UI polish:** functionality took priority over smooth portrait-to-landscape transitions and retry controls.
- **Architecture:** no pass-through use cases; partial DTO-to-UI separation.
- **Synchronization:** server-first caching without a freshness policy.

## 3. State management and side effects

UI → Cubit → Repository → API/cache. Cubits emit loading, success, or error states; widgets rebuild from them. Network and storage side effects stay in the repository.

`PokedexCubit` shares selection between list and details. Coordinating both layouts adds navigation complexity but preserves selection and detail state when resizing. Keeping route-based navigation in the compact layout was also intended to preserve the iOS swipe-back gesture.

## 4. Offline and cache

Hive stores JSON pages by limit/offset and details by Pokémon name. API failures fall back to previously cached data; uncached data requires a connection.

Successful server responses overwrite the cache without diffing. There is no format version or TTL.

If remote ordering changes, mixing fresh and cached pages may cause duplicates or missing entries. This is not thoroughly tested.

## 5. Flutter Web

Below 900 px, details open on a separate screen. Wider screens use a split view for browsing without leaving the list, preserving scroll position and selection. A card grid was considered, but the split view was preferred despite its navigation complexity.

Carousel arrows make image switching discoverable and usable with a mouse.

Current limitations: no direct detail URLs, limited browser navigation testing, a noticeable animation jump when changing orientation, and no highlight for the selected list item in split view.

## 6. Clean code examples

- **Reuse:** `PokemonRepository._getWithCache` shares request, persistence, and fallback logic across pages and details.
- **Presentation models:** `PokemonItemModel` and `PokemonTypeModel` keep formatting and derived values out of widgets.
- **Focused widgets:** `PokemonStats`, `PokemonTypePill`, and `PokemonImage` each handle one UI responsibility.
- **Centralized styling:** `PokemonTheme` extends `ThemeExtension` and holds shared colors and text styles, accessed through `context.pokemonTheme` instead of repeating values in widgets.

## 7. Testing

Repository tests cover persistence, fallback, pagination, and cache write failures. Widget tests check layout changes and preservation of selection, detail state, and scroll position because this navigation had caused issues. Further test priorities are listed below.

## 8. Git workflow

I usually squash PRs before merging into one commit with a descriptive summary. I plan to do the same before submitting this exercise.

## 9. Next priorities

1. **Error recovery:** pagination keeps loaded items visible after a failure. Scrolling to the end again retries the request. Add retry controls for the initial list request and the detail screen.
2. **Tests:** cover Cubit error/retry flows, offline behavior after restart, and Chrome navigation.
3. **Navigation and UI polish:** reflect selection in the URL, support browser Back/Forward, smooth layout changes, and highlight the selected list item in split view.
4. **Cache freshness:** consider a TTL for cached data, while keeping expired entries available as an offline fallback.
5. **UI models:** complete DTO-to-UI separation so widgets consume presentation models.
