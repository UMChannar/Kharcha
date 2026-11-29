# Kharcha - project instructions

Local-only PKR money manager (Flutter, iOS + Android). Feature status lives in `FEATURES.md`. Workflow, agents and git rules are in the user's global CLAUDE.md.

## Stack
Flutter, drift (SQLite, `drift_flutter`), `provider` + `ChangeNotifier` (MVVM), `intl`.

## Architecture (`lib/`)
- `core/`: pure helpers (`money`, `time`, `errors`, `logging`, `text`, `format`).
- `data/db/`: `app_database.dart`, `tables/`, `default_categories.dart`. `data/repositories/`: the only code that touches the DB.
- `data/import/`: pure Dart xlsx reader and portfolio parser (isolate-safe, no Flutter imports in these files; run via `Isolate.run`).
- `domain/`: pure calculators and immutable value types (`models/`).
- `ui/`: `theme/` (tokens), `common/` (shared widgets), `shell/`, then one folder per feature (`home`, `expenses`, `insights`, `spending`, `categories`, `savings`, `investments`, `salary`, `settings`, `import`, `more`).

## Commands (always use full paths; the project folder name contains a space, so quote it)
- Deps: `/Users/umchannar/Development/flutter/bin/flutter pub get`
- Codegen: `/Users/umchannar/Development/flutter/bin/dart run build_runner build --delete-conflicting-outputs`
- Migrations: `/Users/umchannar/Development/flutter/bin/dart run drift_dev make-migrations`
- Analyze: `/Users/umchannar/Development/flutter/bin/flutter analyze` (must print `No issues found!`)
- Test: `/Users/umchannar/Development/flutter/bin/flutter test`
- Run: `/Users/umchannar/Development/flutter/bin/flutter run -d <device>`

## Releases
- Tag-driven via `.github/workflows/release.yml` (tags `v*`). The tag must equal the pubspec version name, and the `+N` build number must increase every release.
- Never create, read, print or commit `android/key.properties` or keystores, and never handle signing passwords (the user does).
- CI sets `KHARCHA_REQUIRE_RELEASE_SIGNING=true`, so an unsigned release build fails.
- Push only `main` and specific tags (`git push origin main vX.Y.Z`); never `--all`/`--mirror`, never push `local-history`.

## Hard rules
- Money is `int` paisa. Never use `double` for amounts. Percent = integer basis points, rounded half-up. `double` only for display ratios.
- Display via `MoneyFormatter` (lakh grouping: `Rs 1,23,456`). Parse via `MoneyParser`.
- Dates are date-only and timezone-neutral: stored as UTC-midnight unix seconds via `DateOnly` / `DateOnlyConverter` (`expenses.spentOn`, `savings_entries.entryDate`, `investment_contributions.contributedOn`, `dividends.receivedOn`), read back as local midnight of the same y/m/d. Never store local-midnight instants. Group by month with `YearMonth`.
- Only repositories touch the DB. ViewModels expose state; views stay thin.
- One widget per file, filename matches the class. No private widget siblings in another file.
- Tokens only: `KharchaColors`, `AppSpacing`, `AppRadii`, `AppTextStyles`. `AppColors` is referenced only from `app_theme.dart` and `kharcha_colors.dart`.
- Reuse `lib/ui/common/` before creating a widget.
- Errors shown to users go through `userMessage()`.
- Log only via `debugLog`; never amounts, notes, or names.
- Every schema change: bump `schemaVersion`, run `make-migrations`, add a step migration (`stepByStep`), keep the generated migration test passing.
- Generated files (`*.g.dart`, `*.steps.dart`, `drift_schemas/`, `test/drift/`) are committed.
- Records created on salary day carry `salaryRunId`. Spending money is derived from the linked records; never store `allocated`.
- Inject `Clock` for anything date-dependent (never call `DateTime.now()` in logic).
- Tests use `AppDatabase(NativeDatabase.memory())`. In widget tests, drift futures need `tester.runAsync`; avoid `watch().first` in code under widget test (use a `get` method).
- Imported records use `RecordSource.import`; only these are deleted on re-import.
- Zero analyzer warnings or infos.
