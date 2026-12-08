/// Static app metadata surfaced to the user, e.g. in the privacy policy.
const String appName = 'maintgenance manager';
const String appPackageName = 'com.stefanronnkvist.maintenancemanager';
const String appCompanyName = 'Stefan Ronnkvist';
const String appWebsite = 'https://stefanronnkvist.com';
const String appVersion = '0.1.83+84';

/// Returns the date the running binary was produced, formatted as
/// `Month D, YYYY`. The build tooling stamps `BUILD_TIMESTAMP` when available;
/// otherwise the current date is used.
String resolveBuildDate() {
  const stamp = String.fromEnvironment('BUILD_TIMESTAMP');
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
