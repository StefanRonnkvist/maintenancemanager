import 'package:material_ui/material_ui.dart';

import '../app/app_metadata.dart';

/// A titled policy block. [paragraphs] render as body text; when [bullets] is
/// true each paragraph is shown as its own list item (used for the projects
/// the policy covers).
class _PolicySection {
  const _PolicySection(this.title, this.paragraphs, {this.bullets = false});

  final String title;
  final List<String> paragraphs;
  final bool bullets;
}

/// Privacy tab showing the StefanRonnkvist.com privacy policy and warranty
/// information, adapted for Maintenance Manager.
///
/// The sections, headings and wording mirror the document published at
/// https://privacy.stefanronnkvist.com/ so the in-app copy and the web copy
/// stay aligned. Only the app name, package and website are interpolated so
/// the page always describes the running binary.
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

  /// Policy sections in the same order as the published page. The projects
  /// block lists package names derived from each project's first web address.
  static const List<_PolicySection> _sections = [
    _PolicySection('Information Collection', [
      'This service may collect information that you provide directly, such '
          'as your name, email address, and the contents of messages you send '
          'through a contact form.',
    ]),
    _PolicySection('Data Storage', [
      'All storage is local to your device. Nothing is stored remotely, and '
          'no data is uploaded to a server or any cloud service.',
    ]),
    _PolicySection('How Information Is Used', [
      'Information you provide is used to respond to inquiries, maintain the '
          'service, and improve its content and functionality.',
    ]),
    _PolicySection('Information Sharing', [
      'Personal information is not sold or rented. It may be disclosed when '
          'required by law or when necessary to protect the service and its '
          'users.',
    ]),
    _PolicySection('Third-Party Services', [
      'No third-party services are used. Because no third-party services are '
          'involved, no data is collected by or shared with third parties.',
    ]),
    _PolicySection('Projects', [
      'This policy applies to each of the following projects. Package names '
          'are derived from the first web address of each project.',
      'Grammar Study — com.stefanronnkvist.grammarstudy',
      'Math Simple — com.stefanronnkvist.mathsimple',
      'Number Pick — com.stefanronnkvist.numberpick',
      'Airline Investor — com.stefanronnkvist.airlineinvestor',
      'Play Poker — com.stefanronnkvist.playpoker',
      'Square Number — com.stefanronnkvist.squarenumber',
      'Shuffle Master — com.stefanronnkvist.shufflemaster',
      'Maintenance Manager — com.stefanronnkvist.maintenancemanager',
      'Image Resize — com.stefanronnkvist.imageresize',
    ], bullets: true),
    _PolicySection('Warranty Disclaimer', [
      'The service and its content are provided as is, without warranties of '
          'any kind. Availability, accuracy, and fitness for a particular '
          'purpose are not guaranteed.',
    ]),
    _PolicySection('Policy Changes', [
      'This policy may be updated periodically. Any changes will be shown on '
          'this page with a revised effective date.',
    ]),
    _PolicySection('Contact', [
      'Questions about this policy? Reach out through the contact details on '
          '$appWebsite.',
      'This policy covers $appName (package $appPackageName, version '
          '$appVersion) and is maintained by $appCompanyName.',
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headingColor = theme.colorScheme.onSurface;
    final bodyColor = theme.colorScheme.onSurfaceVariant;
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
              for (final section in _sections)
                _Section(
                  section: section,
                  headingColor: headingColor,
                  bodyColor: bodyColor,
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

/// A titled block of policy paragraphs, or a bulleted list when the section
/// is marked [_PolicySection.bullets].
class _Section extends StatelessWidget {
  const _Section({
    required this.section,
    required this.headingColor,
    required this.bodyColor,
  });

  final _PolicySection section;
  final Color headingColor;
  final Color bodyColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = theme.textTheme.bodyMedium?.copyWith(
      color: bodyColor,
      height: 1.5,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: headingColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          if (section.bullets)
            for (final item in section.paragraphs)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•  ', style: textStyle),
                    Expanded(child: Text(item, style: textStyle)),
                  ],
                ),
              )
          else
            for (final paragraph in section.paragraphs)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(paragraph, style: textStyle),
              ),
        ],
      ),
    );
  }
}
