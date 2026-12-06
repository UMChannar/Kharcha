<div align="center">

<img src="assets/icon/app_icon.png" width="96" alt="Kharcha app icon">

# Kharcha

**A local-only money manager for PKR: daily spending, savings pots, salary-day automation and investment tracking.**

![Flutter](https://img.shields.io/badge/Flutter-stable-02569B?logo=flutter&logoColor=white)
![Platforms](https://img.shields.io/badge/platform-iOS%20%7C%20Android-1B5E20)
![License: MIT](https://img.shields.io/badge/license-MIT-green)

</div>

## Download

Android only: get the latest APK from the [Releases page](https://github.com/UMChannar/Kharcha/releases/latest).

1. On your phone, download `kharcha-<version>.apk` from the latest release.
2. Open the file. Android will ask you to allow installing from unknown sources for your browser or file manager; allow it.
3. Updates install over the old version and keep your data.

## Screenshots

| Home (Dark) | Home (Light) | Spending | Insights |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" width="200"> | <img src="docs/screenshots/light.png" width="200"> | <img src="docs/screenshots/spending.png" width="200"> | <img src="docs/screenshots/insights.png" width="200"> |

| Salary day | Savings | Invest |
| :---: | :---: | :---: |
| <img src="docs/screenshots/salary.png" width="200"> | <img src="docs/screenshots/savings.png" width="200"> | <img src="docs/screenshots/invest.png" width="200"> |

## Features

**Daily expenses**
- Add an expense in a few taps: amount, category, optional note and date.
- Browse a month at a time, grouped by day with daily totals.
- Insights by category, by day and over the last 12 months.
- Ten default categories that you can add, rename or remove.

**Savings pots**
- Pots with running balances that carry over month to month.
- Deposit, withdraw and review the history. A balance can never go negative.

**Salary day**
- On your salary day Kharcha shows one pre-filled screen: bills, savings and SIP investments.
- Adjust anything, then confirm. A month can never be applied twice.
- See how much spending money is left after your allocations.
- Missed months are offered one by one, oldest first, and can be skipped.

**Investments tracker**
- Holdings with monthly SIP contributions, dividends and month-end portfolio value.
- Yearly SIP, Performance and Dividend views.
- Profit/loss, return %, yield on cost and your largest holding at a glance.

**Spreadsheet import**
- One-time `.xlsx` import with a preview before anything is saved.
- Safe re-import: only imported records are replaced, your own entries are never touched.

**Everywhere**
- Pakistani lakh formatting with tabular numerals (for example `Rs 1,23,456`).
- Light (Ivory Ledger), Dark (Obsidian Vault), and System theme switching in Settings & More.

## Privacy

Everything stays on your device in a local SQLite database. There are no accounts, no network calls and no analytics.

## Tech stack and architecture

- Flutter with `provider` and `ChangeNotifier` (MVVM).
- [drift](https://drift.simonbinder.eu/) (SQLite) with step-by-step migrations and generated migration tests.
- Repositories are the only code that touches the database; domain calculators are pure Dart.
- Money is stored as integer paisa, percentages as basis points, and dates are timezone-neutral.

```
lib/
  core/      pure helpers (money, time, errors, logging, text, format)
  data/
    db/            drift database, tables, default categories
    repositories/  the only code that touches the database
    import/        pure Dart .xlsx reader and portfolio parser
  domain/    pure calculators and immutable value types
  ui/
    theme/   design tokens
    common/  shared widgets
    shell/   app shell and navigation
    ...      one folder per feature (home, expenses, spending, savings,
             investments, salary, settings, import, more)
```

## Getting started

Prerequisite: the [Flutter](https://docs.flutter.dev/get-started/install) stable SDK.

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Checks:

```sh
flutter test
flutter analyze
```

## Releasing

One-time setup:

1. Create an upload keystore outside the repo (alias `upload`) and back it up somewhere safe.
2. Create the gitignored `android/key.properties` from this template (`storeFile` must be an absolute path):

   ```
   storeFile=/absolute/path/to/kharcha-upload.jks
   storePassword=<store password>
   keyAlias=upload
   keyPassword=<key password>
   ```

   Without this file, release builds fall back to debug signing.
3. Add these repository secrets for CI: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.

Each release:

1. Bump `version:` in `pubspec.yaml` (raise the `+N` build number every time) and commit.
2. Tag and push: `git tag vX.Y.Z`, then `git push origin main vX.Y.Z`. The tag must equal the pubspec version without `+N`.
3. The workflow publishes `kharcha-X.Y.Z.apk` as a GitHub Release.

If a run fails, delete the tag and any release, fix the problem, and tag again.

## Roadmap

- Backup and export (SQLite copy, CSV) and restore
- Undo a salary run
- Per-category budgets
- Charts
- Salary-day notification
- App lock

## License

Released under the [MIT License](LICENSE).
