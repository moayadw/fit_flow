# CLAUDE.md – FitFlow (Flutter)

Act as a senior Flutter developer. Production quality, minimal code, no over-engineering.

## Commands
flutter pub get · flutter analyze · flutter test · dart format lib test

## Architecture
- Feature-first, one folder per page:
  lib/
  ├── app/                                   # app-level routing (startup gate)
  ├── core/{theme,constants}                 # app-wide tokens and config
  ├── shared/widgets/                        # widgets used by 2+ features
  └── features/<feature>/presentation/
      ├── widgets/                           # shared inside this feature (2+ pages)
      └── <page>/
          ├── <page>_view.dart
          ├── providers/                     # this page's ChangeNotifiers
          └── widgets/                       # used ONLY by this page
- Tokens: AppColors, AppTextStyles (Lexend via google_fonts), AppAssets – `abstract final class`, static members.
- Import `package:material_ui/material_ui.dart`, not flutter/ material.dart.

## Widget placement
1. Used by ONE page → `<page>/widgets/`
2. Used by 2+ pages in the SAME feature → `<feature>/presentation/widgets/`
3. Used by 2+ FEATURES → `lib/shared/widgets/`
4. Generic building blocks (buttons, text fields, cards/containers, app bars, dividers, links, decorations) → always `lib/shared/widgets/`, even if only one page uses them so far.
- Check shared/widgets and the feature's widgets folder before creating a widget. Reuse, don't duplicate.
- When a widget becomes needed elsewhere, MOVE it up one level (page → feature → shared) and update imports. Never copy it.
- Shared widgets: generic, configured by parameters, no feature-specific text or logic. Named by what they are (`PrimaryButton`, `AppTextField`), not where they're used.
- Page widgets: named after their role on the page (`LoginForm`, `SplashLogo`). No business logic (that lives in providers).

## Widget rules
- StatelessWidget ONLY. Never StatefulWidget. State lives in Provider (ChangeNotifier), in `<page>/providers/`.
- Put `ChangeNotifierProvider` around the smallest subtree that uses it; static parts stay outside.
- Every UI piece is its own widget class, one widget per file, snake_case file name matching the class.
- Never write methods/functions that return widgets (_buildX()).
- No hard-coded colors, text styles, sizes or asset paths – use tokens or named `static const` fields.
- Doc comment with Figma node: `/// Splash logo (Figma node 200:124).`
- Exact Figma values for spacing, sizes and colors.
- Modernize outdated design: if a Figma element looks outdated, placeholder-like or off-brand (old or wrong third-party logos, generic icons where the FitFlow mark belongs, dated styles), implement a current version instead: official brand assets, current platform guidelines, the FitFlow logo. Keep Figma's layout, spacing and colors. List every deviation in the reply. Don't redesign the FitFlow logo itself without asking.

## Performance
- `const` constructors and widgets everywhere possible.
- No heavy work in build(): no parsing, sorting or API calls.
- Lists: ListView.builder / SliverList, never Column of many items.
- Rebuild only what changes: Selector / context.select, not whole-screen Consumer.
- Images: set width/height, cacheWidth for large images; SVG via flutter_svg.
- Prefer MediaQuery.sizeOf(context) over MediaQuery.of(context).
- Avoid Opacity/ClipPath/IntrinsicHeight when a cheaper option exists.

## Quality
- Handle loading, empty and error states, safe areas and small screens.
- Null-safe, typed parameters, no `dynamic`, no `!` without a reason.
- Add Semantics labels for icons and images.
- No new packages without asking.
- Finish with: dart format + flutter analyze = 0 issues.

## Workflow (saves tokens)
- Plan in 3–5 bullets first; wait for my OK on big changes.
- Read only the files you need; don't re-read unchanged files.
- Edit with small targeted changes; never rewrite whole files without reason.
- Don't paste full files in replies – summarise what changed.
- Short answers: what changed, why, anything I must do. No long explanations unless I ask.
- One screen or feature at a time.

## Tests
- Widget tests: GoogleFonts.config.allowRuntimeFetching = false in setUpAll.

## Git
- Don't commit unless asked.