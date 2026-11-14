# Senfy

- Keep changes focused on a small, publishable MVP. Real store billing is a separate stage; demo billing must be explicit.
- Do not start emulators, simulators, or connected-device test runs. The user checks the app manually.
- Automatic verification is limited to `flutter analyze`. Do not run tests, builds, APK/IPA preparation, emulators, simulators or applications unless the user explicitly requests that action. The user performs runtime and device checks.
- Earlier plans and build/test checklists are historical and do not grant permission to run those actions. Do not start them in the background or as a follow-up to a code fix.
- If tests are explicitly requested, keep them minimal: money arithmetic, data preservation/backup/conversion, Premium access and startup routing. Avoid golden tests and large UI/integration suites.
- Use feature-first Clean Architecture: pure Dart domain, adapters/DTOs in data, Bloc<Event, State> in presentation; never introduce Cubit. Inject dependencies through constructors at app composition.
- Select dev/prod application behavior only through `APP_ENVIRONMENT`, independently of Flutter debug/profile/release mode. Pass the typed environment through constructors. UI invariants use ordinary runtime validation rather than build-mode-dependent assertions.
- Shared UI must use the UI kit and theme tokens; user-visible copy belongs in ARB/gen_l10n.
- Every ARB message must have matching `@messageKey` metadata with a description in both locales. Preserve placeholder names and types, describe their meaning, and keep plural parameters consistent across languages. Keep `required-resource-attributes` enabled.
- Do not end user-visible localized labels, hints, validation errors, notifications or standalone display lines with a full stop. Preserve meaningful punctuation within sentences, questions, abbreviations, numbers and URLs. This applies to both Russian and English; ARB metadata descriptions are not user-visible copy.
- The app is not released. Do not add migrations or compatibility code for previous app names. Use `senfy.sqlite` directly and preserve its schema and version-1 financial backup format. Startup presentation preferences never enter financial backups.
- Keep documentation in this file and a concise README.md. Do not add reports, progress logs or separate setup/checklist Markdown files unless explicitly requested.
- The startup paywall is shown once. Display the RevenueCat paywall with only a Flutter close overlay: start a five-second circular countdown when the screen opens, then show the close button even if the paywall is still loading. Do not wait for SDK readiness or impression events, or restart the countdown on retry. Show a loading indicator while the offering has not arrived and no failure has been reported. Failures allow immediate dismissal. Count elapsed time independently of animation frames and keep countdown updates local to the close overlay. Never add artificial launch delays before displaying the app.

## Companion

- Companion progress lives separately from the financial database and backup v1; do not introduce migrations
- Care rewards are idempotent per local day/week; only the first spending plan earns its setup reward
- Quest stages are claimed once per track/stage; ledger progress counts unique entry IDs with the first observed type, including after deletion/reimport
- Recording, petting, decorating and backup habits count distinct local dates; decorating requires an actual room change and backups require a successful export
- Companion levels and free room unlocks derive from earned hearts; movement and reactions respect reduced motion and pause when hidden or backgrounded
- The shell cat uses separate Spine attachments and joint chains with measured navigation/perch anchors; keep route ticks local to presentation, preserve hit testing outside the pet and pause on inactive routes/background
- Pets support the user: no hunger, death, penalties for overspending or loss of earned decorations
- Premium decor uses `senfy_premium`; confirmed Free/Expired restores free decor, unknown status does not remove equipped items

## Code layout

- Use two spaces for indentation and an 80-column Dart formatter width.
- Keep calls, constructors (including widgets), parameter lists and collections on one line without a trailing comma when they fit within 80 columns. Do not force wrapping just because there are multiple arguments. Wrap when they do not fit; use trailing commas for multiline lists. Let the formatter manage trailing commas automatically rather than preserving forced line breaks.
- Prefer `_emitFailure(error, emit, notify: true);` over splitting that short call across multiple lines with a trailing comma.
- Separate constructors, fields, getters, lifecycle methods and event handlers with blank lines. Group related statements inside methods with a blank line between steps.
- Declare one field per line. Do not compress multiple declarations or statements into one line.
- Register typed Bloc events in constructors and put behavior into named private handlers. Every feature Bloc has separate bloc/event/state files.
- Use braces for control-flow blocks and keep import directives ordered.
- Let dart format handle alignment; never use tabs or manual column padding.
- Do not hand-edit generated Dart files. Short calls with any number of arguments and simple getters stay on one line when they fit within the line limit.
- Use absolute package imports and exports throughout handwritten Dart code, including tests and references to neighboring application files. Import application code through `package:senfy/...`. Keep test helpers in `test/support` and use relative imports and exports for those helpers within `test`; this is the only exception. Keep generated files and relative `part` directives unchanged.
- Group presentation code by feature flow, keeping each flow's Bloc, events and states together in a `bloc` directory. Keep feature-specific components and tokens within their feature; put genuinely reusable UI in the shared UI kit.

## Static types

- Never use explicit or inferred `dynamic` in handwritten application or test code, including collection type arguments and raw `List`/`Map` types. Use concrete static types or generic type parameters such as `T` and `K, V`.
- Generic APIs must preserve their type parameters; generics are not an exception that permits replacing a type with `dynamic`.
- Use `Object?` for unknown external values, then validate or explicitly narrow them at the data boundary. JSON objects use `Map<String, Object?>` and JSON arrays use `List<Object?>`.
- Specify type arguments on immutable collection factories, particularly nested `List<T>.unmodifiable` and `Map<K, V>.unmodifiable`; do not rely on runtime casts to repair inferred collection types.
- Type nested collection literals at creation as well. A typed return annotation does not guarantee safe inference when a factory accepts weakly typed input.
- Keep strict casts, strict inference, strict raw types and dynamic-call checks enabled. Do not edit generated files to satisfy handwritten-code rules.

## Enumerated values

- Represent closed sets of application values (plans, modes, statuses and action choices) with descriptive enums, not magic strings such as `'annual'`, string flags or a string plus a duplicate boolean.
- Pass the enum through domain contracts, Bloc events/states and presentation. Use exhaustive switches when selecting behavior or localized labels.
- Keep serialized strings, platform codes and external product identifiers at data/platform boundaries with explicit mappings that preserve existing formats. User-entered text and open-ended identifiers remain strings.
- Declare stable external codes once in enum metadata or adapter constants; do not compare raw codes in application logic.
- Apply this to currency, language, theme, category icons, built-in categories, plans and dialog decisions throughout the app. Keep JSON/SQLite fields and platform protocol codes compatible; these boundary strings are not application state.

## Dart shorthand and widgets

- Do not build UI through helper methods, top-level functions or getters returning widgets. Extract named private `StatelessWidget` or `StatefulWidget` classes in the same file instead. Do not evade this rule by renaming a helper or changing its return type.
- Keep implementation parts used by only one screen private in that screen's file, including existing extracted sections. Standalone screens, dialogs and reusable components may have their own files. Pass data and callbacks through constructors and preserve controller ownership and inherited context boundaries.
- Exceptions to the widget-helper rule are required Flutter framework overrides (`build` and the `SnackBar.withAnimation` configuration copy), Flutter/Bloc builder callbacks, and the existing `SubscriptionUi.paywall` SDK factory contract and its implementations. Keep these exceptions narrow and documented.
- Prefer Dart dot shorthand by default when the expected static type is unambiguous: `.english`, `.usd`, `.center`, `.all(...)` and `.new(...)` where the language permits it. Instance methods keep their receiver, for example `state.copyWith(...)`. Keep a qualified type name when inference has no context or when it improves clarity; never weaken a type or introduce `dynamic` to use shorthand.
- Do not create widget lists with collection `for` or loops that append widgets. Use `ListView.builder`/`ListView.separated`, `GridView.builder` or sliver builders for repeated content. Use typed `List.generate` for small finite layouts, dropdown items and APIs that require an eagerly created list. Ordinary loops over domain/report data remain allowed.
- Use the shared BuildContext extensions: `context.textTheme`, `context.colorScheme`, `context.theme`, `context.colors`, `context.l10n`, `context.locale`, `context.localeName`, `context.appLanguage`, `context.isDark`, `context.screenSize`, `context.textScaler` and `context.viewInsets`. Keep these presentation-only; domain code must not depend on BuildContext.
- Never read inherited-dependent context values (localizations, theme, MediaQuery or `watch`/`select`) inside provider `create` callbacks or `initState`. Resolve them in `build`/`didChangeDependencies` and pass plain values into Bloc constructors. Dependency lookup inside `create` must use non-listening `context.read`.
