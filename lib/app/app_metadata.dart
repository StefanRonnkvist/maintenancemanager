/// Static app metadata surfaced to the user, e.g. in the privacy policy.
const String appName = 'Maintenance Manager';
const String appPackageName = 'com.stefanronnkvist.maintenancemanager';
const String appCompanyName = 'Stefan Ronnkvist';

/// Person shown as the Programmer in the Privacy Policy tile (and reported
/// with every build).
const String appDeveloper = appCompanyName;

const String appWebsite = 'https://stefanronnkvist.com';

/// Version as published (`x.y.z+n`), kept in sync with `pubspec.yaml` by
/// `scripts/bump-version.ps1`.
const String appVersion = '0.1.92+93';

/// Build date as `YYYY-MM-DD` for app-data reporting and diagnostics.
///
/// Overridable at build time with `--dart-define=BUILD_TIMESTAMP=2026-12-01`
/// or `--dart-define=BUILD_DATE=2026-12-01`; otherwise the current date is used.
String resolveIsoBuildDate() {
  const stamp = String.fromEnvironment(
    'BUILD_TIMESTAMP',
    defaultValue: String.fromEnvironment('BUILD_DATE'),
  );
  final parsed = stamp.isEmpty ? null : DateTime.tryParse(stamp);
  final date = parsed ?? DateTime.now();
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}

/// Returns the date the running binary was produced, formatted as
/// `Month D, YYYY`. The build tooling stamps `BUILD_TIMESTAMP` when available;
/// CI builds may also pass `--dart-define=BUILD_DATE=YYYY-MM-DD`; otherwise the
/// current date is used.
String resolveBuildDate() {
  const stamp = String.fromEnvironment(
    'BUILD_TIMESTAMP',
    defaultValue: String.fromEnvironment('BUILD_DATE'),
  );
  final parsed = stamp.isEmpty ? null : DateTime.tryParse(stamp);
  final date = parsed ?? DateTime.now();
  const months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}
