# Kharcha - Features

Kharcha is a local-only money manager for iPhone and Android (PKR). Everything is stored on the phone: no accounts, no internet.

Status: ✅ done (Phase 1, 2, 3 and 4) | ⏳ planned (phase) | 💤 later

## Daily expenses
- ✅ Add an expense in a few taps (amount, category, optional note, date; no future dates)
- ✅ Edit and delete expenses
- ✅ Home: spent this month, top 3 categories, 5 most recent expenses
- ✅ Spending > Log: month switcher, expenses grouped by day (Today / Yesterday / date) with day totals
- ✅ Spending > Insights: by category (with %), by day, last 12 months
- ✅ Categories: 10 defaults, add, rename, remove (archived if it has expenses; last one cannot be removed)
- ✅ Light and dark theme

## Savings pots
- ✅ Pots with running balances (default "Savings" pot), deposit and withdraw, history
- ✅ Balance can never go negative; default pot cannot be archived; a pot is archived only at zero balance
- ✅ Home shows total saved and a portfolio glance

## Investments tracker (mirrors the spreadsheet)
- ✅ Holdings, monthly SIP contributions, dividends (net), whole-portfolio month-end value
- ✅ Yearly views: SIP tracker, Performance tracker, Dividend tracker, year-end summary, portfolio summary
- Formulas (all derived from stored facts, never stored):
  - Carried in (Initial / Prior Years) = contributions (or dividends) before 1 Jan of the year
  - Holding total = carried in + sum of Jan..Dec
  - Total invested (month) = all contributions up to the end of that month
  - Profit/Loss = portfolio value - total invested (blank if no value for that month)
  - Return % = P/L / total invested (blank if invested is 0)
  - Year-end uses December's P/L and return
  - Share of portfolio = holding invested / total invested
  - Yield on cost = total dividends / total invested
- 💤 Per-holding valuations (whole-portfolio value only for now)

## Salary day: prompt and confirm
- ✅ Phase 3: salary day (1-28), default salary, allocation rules (bills, savings, investments; fixed or % of salary)
- ✅ Phase 3: on salary day one screen shows everything pre-filled; adjust and confirm; a month can never be applied twice
- ✅ Phase 3: salary tracking starts December 2026 (first prompt on salary day in Dec)
- ✅ Phase 3: missed months are prompted one by one, oldest first, each skippable
- ✅ Phase 3: over-allocation (more than salary) blocks Confirm
- ✅ Phase 3: bills are recorded as expenses but excluded from "spending money left" (they still show in Insights)
- ✅ Phase 3: "Remind me later" snoozes until the next app launch; you can record any time from Home or More > Salary history
- ✅ Phase 3: rules pointing at a removed target show on the salary screen and must be edited or unticked

## Spreadsheet import
- ✅ Phase 4: one-time import of "Investment Portfolio.xlsx" from More > Import spreadsheet (literal numbers only, formulas ignored)
- ✅ Phase 4: holdings in the file are matched to existing holdings by name; near matches are suggested and can be changed in the preview
- ✅ Phase 4: month-end values already in the app are kept, not overwritten
- ✅ Phase 4: re-import replaces only imported records; manual and salary-day records are never touched

## Later
- 💤 Backup/export (SQLite copy, CSV), restore
- 💤 Undo a salary run, process a skipped month later
- 💤 Per-category budgets, charts, salary-day notification, app lock

## Decisions
- Bundle ID: `com.umchannar.kharcha`
- Number format: Pakistani lakh grouping, e.g. `Rs 1,23,456`, `Rs 1,00,00,000` (Rs 1 crore)
- Salary-day bills are expenses but not counted against "spending money left"
- Whole-portfolio valuation only for now; per-holding later
- Moving money between pots is a withdrawal plus a deposit (no Move action yet)
- Negative-balance rule checks only the pot's final balance after a change
- Savings withdrawals do not create expenses
