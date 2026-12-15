# Maintenance Manager

Maintenance Manager is a multiplatform Flutter application for organizing equipment, spare parts, people, businesses, work orders, email compositions, and local database records. Its Application DB tab provides editable local key/value records alongside robust CSV import, export, and templating tools for all managed tables. The app boots on Application DB in Dark appearance; switch between System, Dark, or Light in Settings. Appearance defaults to Dark upon restart, while your customized tab order is saved locally on the device. The top navigation bar distributes space evenly between tabs and scrolls smoothly horizontally when the viewport is narrower than the full tab bar width.

## Main tabs

The application entry point in `lib/main.dart` launches `lib/app.dart`, which hosts the adaptive primary tab bar, theme management, and shares People and Business collections across dependent tabs.

- **Equipment** — select or enter an equipment category and equipment name, link the record to a saved business and branch location, and track local name/number, manufacturer, model, serial number, maintenance manual, publisher, and up to four optional subsections. Category and equipment names can be selected from bundled standard lists or entered manually. Forms start collapsed; tap to expand, and tap any row in the sortable table to edit.
- **Spare Parts** — record OEM and vendor part numbers and descriptions, serial numbers (comma or newline separated), stock levels, storage location, vendor, and vendor branch location. Link parts directly to businesses marked Vendor; selecting a saved row displays matching on-site personnel, and tapping a contact opens Message with recipient, subject, and part details prefilled.
- **Work Order** — select a saved business and location to view its address, direct phone, and nearest airport. Select equipment at that location, review on-site personnel and Principle-business contacts, select a component category and component, and add service notes. Save numbered work orders locally; open a row in Saved Work Orders or Completed Work Orders to edit, print, mark complete, or reopen. Printing renders the document to a clean PDF directly on the device and opens the system print dialog (with Save as PDF support) without transmitting data externally.
- **People** — store name, title, address, direct phone, extension, mobile phone, email, nearest airport, and linked business and work location. Mark individuals as Remote Work when appropriate.
- **Business** — register Customer, Vendor, or Principle entities with corporate address, direct phone, nearest airport, and up to four branch locations, each with its own address, direct phone, and nearest airport. Add custom airports to the selectable list at any time.
- **Information** — Contact submits a support question with app/device diagnostics; Submissions downloads the published responses CSV and filters it to this package. Both need internet access.
- **Message** — compose emails using contacts stored in People. Filter To and Cc recipient choices by business and location, and select Principle-business contacts separately (automatically appended to Cc). Tapping Send saves the composition to local message history and opens your system email client via a `mailto` link; Maintenance Manager never transmits emails directly or logs delivery. Tap saved history rows to delete.
- **Application DB** — default startup tab. Manage local key/value records or import/export CSV for Equipment, Spare Parts, People, Business, Work Order, and Messages. Generate blank/example templates. Imports append records that match the selected table’s headers; check for duplicates. At startup the app also reports its developer name, app name, package name, and build date to the developer website (best-effort, never blocking startup).
- **Help** — expandable, practical in-app guidance covering Getting started, Equipment, Spare Parts, Work Order, People and Business, Message, Application DB and CSV, Information, Settings, and Saved data and backup.

Use **Settings → Tab order** to reorder tabs by dragging handles; your tab arrangement is saved in device preferences. Select System, Dark, or Light appearance in Settings; appearance resets to Dark upon restarting.

## Data and privacy

Equipment, spare parts, people, businesses, work orders, message history, and Application DB records are stored 100% locally on the device via `shared_preferences` JSON storage. Clearing application data or uninstalling will erase these records; export CSV backups regularly via Application DB. Message dispatches a `mailto` link to an external email client; actual delivery is handled entirely by your system email provider. Work orders are printed by generating a local PDF directly in memory. At startup the app POSTs its developer name, app name, package name, and build date to `https://stefanronnkvist.com/appdata.php`; the CSV published at `https://stefanronnkvist.com/appdata.csv` is public. No device ids, user content, or local records are sent. Support inquiries submitted via Contact transmit user-entered name, email, question, app version, and basic platform/layout diagnostics to the configured support endpoint. Review the Contact form before submitting sensitive information.

## Source layout

- `lib/main.dart` — Flutter entry point, launches the app.
- `lib/app.dart` — MaterialApp setup, theme mode controller, adaptive equal-width tab bar, tab reordering, and state hub for shared collections (`_people`, `_businesses`).
- `lib/app/app_metadata.dart` — static application constants (name, package, developer, version, build date helper).
- `lib/models/` — structured data models:
  - `app_tab.dart` — `AppTab` enum, display titles, and tab icons.
  - `business_entry.dart` — shared entity model for businesses, locations, and personnel contacts.
  - `equipment_record.dart` — equipment specifications and optional subsection records.
  - `spare_part_record.dart` — spare-part inventory, OEM/vendor specifications, and stock data.
- `lib/services/` — persistent local-record storage, RFC 4180 CSV parsing/templates, and the startup app-data reporter.
- `lib/tabs/` — primary top-level screen views:
  - `equipment_tab.dart` — equipment management with collapsible creation form and sortable data table.
  - `spare_parts_tab.dart` — spare-part inventory with vendor linking and message prefilling.
  - `work_order_tab.dart` — work order creation, location linkage, and on-device PDF generation/printing.
  - `business_tab.dart` — unified controller for People and Business tabs using `BusinessTabKind`.
  - `information_tabs.dart` — subtab coordinator hosting Contact and Submissions.
  - `message_tab.dart` — email composer with business filtering and persistent history.
  - `application_db_tab.dart` — key/value record editor and CSV import/export hub.
  - `help_tab.dart` — expandable reference and user manual covering every tab and feature.
- `lib/contact/` — Contact support form and online Submissions CSV viewer.
- `lib/widgets/` — reusable tab headers, collapsible forms, responsive form/table layouts, and sortable data tables shared by management screens.
- `assets/` — bundled component lists, airports, CSV samples, and the store icon.
- `scripts/` — PowerShell automation scripts:
  - `audit-docs.ps1` — validates documentation consistency across code, store listings, and README.
  - `bump-version.ps1` — synchronized version bumping across `pubspec.yaml`, MSIX, and Android.
  - `build-release.ps1` — automated multiplatform release builds.
  - `cleanup-ephemerals.ps1` & `cleanup-android-outputs.ps1` — build artifact cleanup.
  - `git-commit-push.ps1` — streamlined git workflow helper.
- `test/` — automated unit and widget tests:
  - `app_data_reporter_test.dart` — startup app-data report fields and failure handling tests.
  - `csv_utils_test.dart` — unit tests for RFC 4180 CSV parsing, quote escaping, and line breaks.
- `store_listing/` — Google Play store metadata:
  - `google_play_short_description.txt` (80-character limit).
  - `google_play_full_description.txt` (4,000-character limit).

## Store listing

Store listing copy is maintained in `store_listing/`:

- `google_play_short_description.txt` (80-character field limit)
- `google_play_full_description.txt` (4,000-character field limit)

## Version and platforms

The app version is `0.1.89+90` (from `pubspec.yaml`); `scripts/bump-version.ps1` keeps `msix_version`, the Android version fields, and `lib/app/app_metadata.dart` in step. Configured release tasks build Android (APK and app bundle), Web, and Windows; the Windows workflow also produces an MSIX package. Android release builds are signed with the release keystore referenced by `android/key.properties` (kept out of source control).

## Development

Install Flutter, then run `flutter pub get` and `flutter run`. Run `flutter analyze` and `flutter test` to verify code quality. To audit the store listing, Help tab, and README against the app, run:

```powershell
pwsh -NoProfile -ExecutionPolicy Bypass -File scripts/audit-docs.ps1
```
