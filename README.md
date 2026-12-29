# Maintenance Manager

Maintenance Manager is a multiplatform Flutter app for organizing equipment, spare parts, people, businesses, work orders, email compositions, and local database records. Its Application DB tab provides editable local key/value records plus CSV import, export, and template tools for every managed table.

The app boots on Application DB in Dark appearance. Appearance can be switched to System, Dark, or Light in Settings; it resets to Dark on restart, while a customized tab order is saved locally. The top tab bar shares space evenly between tabs and scrolls horizontally when the viewport is narrower than the full bar.

## Main tabs

`lib/main.dart` launches `lib/app.dart`, which owns the primary tab bar, theme mode, and the shared People and Business collections.

- **Equipment** — pick or type an equipment category and equipment name, link the record to a saved business and location, and track local name/number, manufacturer, model, serial number, maintenance manual, publisher, and four optional subsections (Subsection 1–4) with the same fields. Forms start collapsed; tap a form header to expand or fold it, and tap a table row to load it for editing. Columns sort and each column has a filter box.
- **Spare Parts** — record OEM and vendor part numbers and descriptions, serial numbers (comma or newline separated), quantity in stock, storage location, vendor, and vendor location. Linking a part to a business marked Vendor lists matching on-site people while editing; tapping a contact opens Message with recipient, subject, and part details prefilled.
- **Work Order** — choose a saved business and location; Location Address, Location Direct Phone Number, and Location Airports fill in from that location. Equipment saved at the chosen business and location is listed for selection, matching on-site people and Principle-business contacts are shown, and you pick a Component Category, Component, and Notes. Save Work Order creates a numbered local record (`DDMMYYYY-N`). Open a row in Saved Work Orders or Completed Work Orders to edit, print, mark complete, or reopen. Printing renders a PDF on the device and opens the system print dialog (with Save as PDF) without sending data anywhere.
- **People** — store name, title, address, direct phone, extension, cell phone, email, nearest airport, linked business and work location, and a Remote Work flag.
- **Business** — register Customer, Vendor, or Principle businesses with a company address, direct phone, nearest airport, and up to four branch locations, each with its own name, address, direct phone, and nearest airport. Add custom airports to the picker at any time.
- **Information** — Contact sends a support question with app/device diagnostics; Submissions downloads the published responses CSV and shows only rows for this app package. Both need internet access.
- **Message** — compose email using contacts stored in People. Filter To and Cc recipient choices by business and location; Principle-business contacts are chosen separately and added to Cc. Send saves the composition to local message history and opens the system email app through a `mailto` link; Maintenance Manager does not send email or track delivery. Tap a row to delete.
- **Application DB** — the startup tab. Manage local key/value records (Name / key and Value). The Table selector chooses Equipment, Spare Parts, People, Business, Work Order, or Messages for the CSV actions: Import CSV, Export CSV, Share example CSV template, Share blank CSV template, and Delete all records in selected table. Imports require headers matching that table's template and add valid rows above existing records; check for duplicates. On startup the app also reports its developer name, app name, package name, and build date to the developer website (best-effort, never blocking startup).
- **Help** — expandable, practical in-app guidance covering Getting started, Equipment, Spare Parts, Work Order, People and Business, Message, Application DB and CSV, Information, Privacy Policy, Settings, and Saved data and backup.
- **Privacy Policy** — the shield button in the top-right app bar (next to Settings) opens the policy in a dialog over the current tab, with no network request. It shows an App information tile (programmer, package name, version, date updated) and the Information Collection, Data Storage, Third-Party Services, Warranty Disclaimer, and Policy Changes sections. Close it to return to the app; it never changes the selected tab.

Use **Settings → Tab order** to reorder tabs by dragging handles; the arrangement is saved in device preferences. Pick System, Dark, or Light appearance in Settings; appearance resets to Dark on restart.

## Data and privacy

Equipment, spare parts, people, businesses, work orders, message history, and Application DB records are stored locally on the device as JSON in `shared_preferences` (keys `equipment_records_v1`, `spare_parts_records_v1`, `people_records_v1`, `business_records_v1`, `work_order_records_v1`, `message_records_v1`, `application_db_records_v1`). Clearing app data or uninstalling erases these records, so export CSV backups through Application DB. Message hands a `mailto` link to an external email client, so delivery is handled by the system email provider. Work orders print by generating a PDF in memory.

At startup the app POSTs its developer name, app name, package name, and build date to `https://stefanronnkvist.com/appdata.php`; the CSV published at `https://stefanronnkvist.com/appdata.csv` is public. No device ids, user content, or local records are sent. Support questions submitted through Contact send the user-entered name, email, question, app/package version, and basic platform/layout diagnostics to `https://stefanronnkvist.com/contact`; review the Contact form before submitting sensitive information.

## Source layout

- `lib/main.dart` — Flutter entry point; starts the app and fires the best-effort app-data report.
- `lib/app.dart` — `MaterialApp` setup, theme mode controller, adaptive tab bar, tab reordering, and state hub for the shared collections.
- `lib/app/app_metadata.dart` — app identity constants (name, package, developer, version) and build-date helpers used by the app-data reporter and the Privacy Policy tile.
- `lib/models/` — data models:
  - `app_tab.dart` — `AppTab` enum, labels, and icons.
  - `business_entry.dart` — shared model for businesses, locations, and people.
  - `equipment_record.dart` — equipment fields and four optional subsection slots.
  - `spare_part_record.dart` — spare-part inventory fields and storage aliases.
- `lib/services/` — `local_record_store.dart` (JSON list storage), `csv_utils.dart` (RFC 4180 parser), `app_data_reporter.dart` (startup report).
- `lib/tabs/` — primary screens:
  - `equipment_tab.dart` — equipment form and table.
  - `spare_parts_tab.dart` — spare-part inventory, vendor linking, message prefilling.
  - `work_order_tab.dart` — work orders, location linkage, PDF export.
  - `business_tab.dart` — unified People/Business controller (`BusinessTabKind`).
  - `information_tabs.dart` — Contact and Submissions subtabs.
  - `message_tab.dart` — email composer and history.
  - `application_db_tab.dart` — key/value records and CSV hub.
  - `help_tab.dart` — expandable in-app reference.
- `lib/contact/` — `contact_page.dart` (support form) and `submissions_csv_page.dart` (published responses viewer).
- `lib/widgets/` — shared UI: `management_tab_layout.dart` (responsive frame), `sortable_data_table.dart` (sortable/filterable table with scroll and empty-state shell), `form_section.dart`, `business_form.dart`, `business_table.dart`, `spare_parts_form.dart`, `spare_parts_table.dart`, `work_order_table.dart`, and `privacy_policy_tab.dart` (in-app policy dialog, no network request).
- `assets/` — bundled data and art: `airports.csv` (airport picker) and `components.csv` (equipment and component pickers), plus the store icon `play_store_512.png`. Sample record CSVs (`business_records.csv`, `equipment_records.csv`, `messages_records.csv`, `people_records.csv`, `spare_parts_records.csv`) are kept in the folder for reference but are not bundled; only the three files listed in `pubspec.yaml` ship with the app.
- `scripts/` — PowerShell automation:
  - `audit-docs.ps1` — checks docs against the app.
  - `bump-version.ps1` — bumps `pubspec.yaml`, MSIX, Android fields, and `app_metadata.dart`.
  - `build-release.ps1` — multiplatform release builds.
  - `cleanup-ephemerals.ps1` & `cleanup-android-outputs.ps1` — build artifact cleanup.
  - `git-commit-push.ps1` — git workflow helper.
- `tool/` — `dependency_snapshot.ps1` and `build_release_appbundle.ps1` build helpers.
- `test/` — `app_data_reporter_test.dart`, `csv_utils_test.dart`, `privacy_policy_test.dart`.
- `store_listing/` — Google Play copy:
  - `google_play_short_description.txt` (80-character limit).
  - `google_play_full_description.txt` (4,000-character limit).

## Version and platforms

The app version is `0.1.93+94` (from `pubspec.yaml`); `scripts/bump-version.ps1` keeps `msix_version` (`0.1.93.94`), the Android version fields, and `lib/app/app_metadata.dart` in step. Configured release tasks build Android (APK and app bundle), Web, and Windows; the Windows workflow also produces an MSIX package. Android release builds are signed with the release keystore referenced by `android/key.properties` (kept out of source control).

## Development

Install Flutter, then run `flutter pub get` and `flutter run`. Run `flutter analyze` and `flutter test` to verify code quality. To audit the store listing, Help tab, and README against the app:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/audit-docs.ps1
```