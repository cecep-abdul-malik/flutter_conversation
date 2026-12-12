# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project overview

A Flutter conversation app that imitates the look and feel of the Claude app (chat list, message thread, composer), but **does not use any AI**. Every "assistant" reply is generated locally as lorem ipsum text.

- Purpose: UI/UX practice and a clean Flutter architecture reference.
- No backend, no network calls, no API keys, no AI SDKs.
- Replies are produced by a local lorem ipsum generator and may be streamed character-by-character or word-by-word to mimic typing.

## Hard rules

- Do NOT add any LLM/AI API, SDK, or network dependency. Replies must stay local lorem ipsum.
- Do NOT copy Anthropic/Claude logos, icons, fonts, or other proprietary assets. Recreate the layout and behavior with original or open-licensed assets (e.g. Material icons).
- Do NOT add secrets, tokens, or `.env` files.
- Do NOT add a dependency without a clear reason; prefer the Flutter SDK and small, well-maintained packages.
- Keep changes focused. Do not refactor unrelated code in the same change.

## Environment

- Development is done on **native Windows** (not WSL). Commands below work in PowerShell; avoid bash-only syntax (`&&` chains with `export`, `$(...)`, `rm -rf`, etc.) in scripts and docs unless a cross-platform alternative is given.
- Use forward slashes in Dart imports and `package:` URIs. Use `path`/`path_provider` for file paths in code; never hard-code `\` or `/`.

## Commands

```powershell
flutter pub get                 # install dependencies
flutter run                     # run on the selected device
flutter analyze                 # static analysis (must pass with no issues)
dart format .                   # format code
flutter test                    # run unit and widget tests
flutter test --coverage         # tests with coverage
```

Before finishing any task, run `dart format .`, `flutter analyze`, and `flutter test`. All three must pass.

## Project structure

Feature-first layout under `lib/`:

```
lib/
  main.dart                  # entry point, runApp only
  app/
    app.dart                 # MaterialApp, routing, theme wiring
    router.dart              # route definitions
    theme/                   # colors, typography, ThemeData (light + dark)
  core/
    constants/               # spacing, durations, strings
    utils/                   # small pure helpers
    widgets/                 # shared, feature-agnostic widgets
  features/
    chat/
      data/                  # repositories, local storage, lorem ipsum generator
      domain/                # models (Message, Conversation), interfaces
      presentation/
        screens/             # full pages (chat screen, conversation list)
        widgets/             # message bubble, composer, typing indicator
        state/               # controllers / notifiers / providers
test/                        # mirrors lib/ structure
```

Guidelines:

- `domain/` must not import Flutter UI code or anything from `data/` implementations.
- `presentation/` talks to `domain/` interfaces, never directly to generator internals.
- One public widget or class per file; file name matches the class in `snake_case`.

## Lorem ipsum "AI" behavior

- Put the generator behind an interface (e.g. `ReplyGenerator`) so the reply source stays swappable and testable.
- The generator takes the user's message as input but may ignore it; output must be deterministic when given a seed (for tests).
- Reply length should vary (short, medium, multi-paragraph) so the UI is exercised with realistic content, including line breaks and long unbroken words.
- Simulate latency and streaming with a `Duration` injected from constants, so tests can use zero delay.
- Support cancelling an in-progress reply when the user leaves the screen or sends a new message.

## UI guidelines

- Match the structure and spacing rhythm of the Claude app: a centered, readable message column with a max width on large screens, a bottom composer that grows with multi-line input, and a clear distinction between user and assistant messages.
- Build with Material 3 (`useMaterial3: true`) and centralize all colors and text styles in `app/theme/`. No hard-coded colors or font sizes inside feature widgets.
- Support light and dark mode.
- Use design tokens from `core/constants/` for spacing and radii instead of magic numbers.
- Layout must be responsive: test narrow phone, wide phone, tablet, and desktop/web widths. Avoid fixed widths and heights; prefer `Flexible`, `Expanded`, `ConstrainedBox`, and `LayoutBuilder`.
- Keep the message list performant: use `ListView.builder`, stable keys, and avoid rebuilding the whole list on every streamed character (rebuild only the active message).
- Respect accessibility: semantic labels on icon buttons, minimum 48x48 tap targets, text scaling up to at least 1.5x without overflow.

## Code style

- Follow the Dart style guide and the rules in `analysis_options.yaml` (`flutter_lints` or stricter). Do not silence lints with `// ignore:` without an explanatory comment.
- Prefer `const` constructors and `final` fields; make models immutable (`copyWith` for updates).
- Keep widgets small. Extract a new widget class instead of a helper method that returns a widget.
- Use `async`/`await` and `Stream`; always cancel subscriptions, timers, and controllers in `dispose()`.
- No `print`; use `debugPrint` or a logger, and remove debug output before finishing.
- Public classes and non-obvious functions get short `///` doc comments. Explain why, not what.

## State management

Use one approach consistently across the app. Check `pubspec.yaml` and existing code before adding anything, and follow what is already in use. If nothing is chosen yet, ask before introducing a new state management package.

## Testing

- Unit-test the lorem ipsum generator (determinism with a seed, length bounds, cancellation).
- Unit-test controllers/notifiers with a fake generator and zero delay.
- Widget-test the chat screen: sending a message adds a user bubble, an assistant reply appears, the composer clears, and empty input cannot be sent.
- Add a regression test for every bug fixed.
- Tests must not depend on real time; inject fake delays or use `fakeAsync`.

## Commit and PR conventions

- Small, focused commits with imperative messages (e.g. `Add typing indicator to chat screen`).
- Mention what was verified (analyze, format, tests, and which device or screen size was checked).
- Include screenshots or a short recording for visible UI changes.

## When unsure

- Prefer the simplest approach that fits the existing structure.
- If a request conflicts with the hard rules above, stop and explain instead of working around them.
- Ask before making architectural decisions that are not covered here (state management package, persistence, navigation package).
