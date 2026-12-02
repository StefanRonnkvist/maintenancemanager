import 'package:material_ui/material_ui.dart';

import '../app/app_metadata.dart';

/// Privacy tab showing the privacy policy adapted for Maintenance Manager.
///
/// Note: several policy paragraphs use string interpolation with values such
/// as `$appName`, `$appPackageName` and `$appVersion`. Those names must be
/// added to the scope of this library (e.g. by `import '../app/app_metadata.dart';`
/// alongside the metadata constants) before this file will compile; in
/// particular `const` paragraph lists cannot interpolate non-const values.
class PrivacyPolicyTab extends StatelessWidget {
  const PrivacyPolicyTab({
    super.key,
    this.usePageScaffold = true,
    this.showHeading = true,
    this.effectiveDate,
  });

  /// When false, the caller already provides a Scaffold (e.g. a pushed
  /// full-screen dialog page), so only the scrollable policy body is built.
  final bool usePageScaffold;

  /// When false, the leading title is omitted because the surrounding tab
  /// already labels the section (avoids a duplicated heading).
  final bool showHeading;

  /// Overrides the effective date. When null it is derived from the running
  /// build, so it always matches the date the binary was produced.
  final String? effectiveDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final headingColor = isDark
        ? const Color(0xFFE6E1E5)
        : const Color(0xFF1C1B1F);
    final bodyColor = isDark
        ? const Color(0xFFCAC4D0)
        : const Color(0xFF49454F);
    final effectiveDate = this.effectiveDate ?? resolveBuildDate();

    final body = SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showHeading) ...[
                Text(
                  'Privacy Policy',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: headingColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Effective date: $effectiveDate',
                  style: theme.textTheme.bodySmall?.copyWith(color: bodyColor),
                ),
                const SizedBox(height: 4),
                Text(
                  'App: $appName  ·  Package: $appPackageName',
                  style: theme.textTheme.bodySmall?.copyWith(color: bodyColor),
                ),
                const SizedBox(height: 24),
              ],
              _Section(
                title: 'Overview',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'Maintenance Manager is a locally stored maintenance record '
                      'manager for equipment, spare parts, work orders, people '
                      'and businesses. Records are kept on your device and '
                      'exported only when you ask for a CSV file.',
                ],
              ),
              _Section(
                title: 'Information we collect',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'We do not collect, transmit or sell any personal data. '
                      'There is no account, no analytics and no advertising in '
                      'Maintenance Manager.',
                  'Support questions you send from Information → Contact are '
                      'submitted with the app version, build details and '
                      'platform diagnostics you can review before sending.',
                ],
              ),
              _Section(
                title: 'How your records are used',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'Equipment, spare parts, work orders, people and business '
                      'records are stored locally and used only to fill the '
                      'forms and lists inside the app.',
                  'Records leave your device only through features you start: '
                      'CSV import/export, message drafts opened in your email '
                      'app, or a support question you send.',
                ],
              ),
              _Section(
                title: 'Local storage',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'Records and your tab order are saved on this device. The '
                      'appearance choice applies only while the app is '
                      'running and resets when it restarts.',
                  'Clearing app data or uninstalling may remove your records.',
                ],
              ),
              _Section(
                title: 'Third-party services',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'The app contacts the support service only when you submit '
                      'a Contact question or load Submissions. It does not '
                      'integrate third-party analytics, crash reporting or '
                      'advertising SDKs.',
                  'Opening an external link uses your system browser, which '
                      'is governed by that browser privacy policy.',
                ],
              ),
              _Section(
                title: 'Children',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'The app is safe to use at any age and does not knowingly '
                      'collect data from anyone, including children under 13.',
                ],
              ),
              _Section(
                title: 'Changes to this policy',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'If this policy changes, the effective date above is '
                      'updated and the new version ships with the next release '
                      'of the app.',
                ],
              ),
              _Section(
                title: 'Contact',
                headingColor: headingColor,
                bodyColor: bodyColor,
                paragraphs: const [
                  'Questions about privacy? Reach out through the contact '
                      'details on $appWebsite.',
                  'This policy is adapted from the general policy at '
                      'https://privacy.stefanronnkvist.com/ and tailored to '
                      '$appName (package name $appPackageName, version '
                      '$appVersion, maintained by $appCompanyName).',
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (!usePageScaffold) return body;

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: body,
    );
  }
}

/// A titled block of policy paragraphs.
class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.headingColor,
    required this.bodyColor,
    required this.paragraphs,
  });

  final String title;
  final Color headingColor;
  final Color bodyColor;
  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: headingColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          for (final paragraph in paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                paragraph,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: bodyColor,
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
