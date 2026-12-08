import 'package:material_ui/material_ui.dart';

/// In-app reference guide; each topic is expandable to keep the page compact.
class HelpTab extends StatelessWidget {
  const HelpTab({super.key});

  // Keep guidance aligned with current tab features, navigation, and data flow.
  static const _sections = <_HelpSection>[
    _HelpSection(
      title: 'Getting started',
      icon: Icons.start_outlined,
      content:
          'Use the tabs along the top to navigate between Equipment, Spare Parts, '
          'Work Order, People, Business, Information, Message, Application DB, Help, '
          'and Privacy. The top tab bar distributes space evenly across tabs; when the '
          'window or screen is too narrow for every label, the bar smoothly scrolls sideways. '
          'Management forms start collapsed for a clean overview; tap any form header to expand '
          'or fold it away. Tap a row in any saved table to inspect or edit details. '
          'Open Settings in the top-right corner to switch between System, Dark, or Light '
          'appearance, or customize your navigation with Tab order. Your preferred tab order is '
          'saved on the device; appearance resets to Dark upon restart. The app always starts '
          'on Application DB.',
    ),
    _HelpSection(
      title: 'Equipment',
      icon: Icons.precision_manufacturing_outlined,
      content:
          'Expand Add equipment to create records. Choose an equipment category and name '
          'from bundled lists or enter custom values. Associate each record with a saved business '
          'and one of its locations, and record the local name and number, manufacturer, model, '
          'serial number, maintenance manual, and publisher. Expand any of the four optional '
          'subsections for detailed equipment notes. Tap Add Equipment to save to local storage. '
          'Tap any row in the sortable equipment table to load and edit its fields.',
    ),
    _HelpSection(
      title: 'Spare Parts',
      icon: Icons.build_outlined,
      content:
          'Expand Add spare parts to enter OEM and vendor part numbers and descriptions, '
          'serial numbers (comma or newline separated), stock quantity, and physical storage '
          'location. Link parts to businesses marked as Vendor and select a specific vendor location. '
          'Tap any saved part to edit it; matching people at that vendor location are displayed '
          'automatically while editing. Tapping a matching contact opens the Message tab with that '
          'person, subject, and part details prefilled.',
    ),
    _HelpSection(
      title: 'Work Order',
      icon: Icons.assignment_outlined,
      content:
          'Expand Work order details and select a saved business and location to automatically '
          'display its address, direct phone, and nearest airport. Select equipment associated with '
          'that business and location, review on-site contacts and Principle-business people, choose '
          'a component category and component, and enter service notes. Save Work Order creates a '
          'numbered local record. Open a row in Saved Work Orders or Completed Work Orders to edit, '
          'mark complete, or reopen it. Tap Print to render a clean, numbered PDF on your device and '
          'open the system print dialog (including Save as PDF) without transmitting data externally. '
          'Work orders can also be exported or imported in Application DB.',
    ),
    _HelpSection(
      title: 'People and Business',
      icon: Icons.people_outline,
      content:
          'People records track contact details: name, title, address, direct phone and extension, '
          'cell phone, email address, nearest airport, business and work location, and a Remote Work '
          'checkbox. Business records are categorized as Customer, Vendor, or Principle, each with '
          'a company address, phone, nearest airport, and up to four distinct branch locations with '
          'their own contact information. You can add new airports to the selectable list at any time. '
          'Saved people and businesses automatically populate options in Equipment, Spare Parts, '
          'Work Order, and Message.',
    ),
    _HelpSection(
      title: 'Message',
      icon: Icons.message_outlined,
      content:
          'Compose emails quickly using contacts stored in People. Filter To and Cc recipient '
          'options by business and location; contacts associated with Principle businesses are '
          'selected separately and appended to Cc. Enter your subject and body, then tap Send. '
          'The app saves the composition locally in Messages history and opens your system email '
          'client via a mailto link; maintgenance manager does not send emails directly or confirm '
          'delivery. Tap a saved message in the table to delete it. Message history can be backed '
          'up or imported as CSV in Application DB.',
    ),
    _HelpSection(
      title: 'Application DB and CSV',
      icon: Icons.table_view_outlined,
      content:
          'Application DB opens first on startup. The Local application records table allows you '
          'to create, edit, and delete arbitrary key/value entries. Use the Table selector to choose '
          'Equipment, Spare Parts, People, Business, Work Order, or Messages for CSV import and export. '
          'Generate Blank Template or Example Template to inspect expected column schemas. When '
          'importing CSV files, records must match expected headers and are appended to existing rows; '
          'review your CSV beforehand to avoid duplicates. On Web, CSV export triggers the browser share '
          'dialog; on desktop and mobile, it opens the system file picker. Use Delete all with care, as '
          'deletions cannot be undone.',
    ),
    _HelpSection(
      title: 'Information',
      icon: Icons.contact_support_outlined,
      content:
          'The Information tab provides two subtabs: Contact and Submissions. Contact allows you '
          'to send questions directly to support; submissions include your name, return email, question, '
          'app/package version, and device/platform diagnostics. Submissions downloads public response '
          'records matching this app package from the support server so you can review published updates. '
          'Avoid including sensitive or private credentials in contact inquiries.',
    ),
    _HelpSection(
      title: 'Privacy',
      icon: Icons.privacy_tip_outlined,
      content:
          'The Privacy tab displays the official Stefan Ronnkvist privacy policy and warranty '
          'governing maintgenance manager. The text is fetched dynamically from the hosted single '
          'source (http://stefanronnkvist.com/privacy text.txt) with a bundled offline fallback, '
          'ensuring policy terms and warranty disclaimers stay current. All user data, equipment '
          'lists, contacts, work orders, and database entries are stored 100% locally on your device. '
          'The app incorporates no third-party analytics, no behavioral tracking, and no advertising. '
          'The effective date displayed reflects the installed build, and an integrated projects table '
          'lists associated covered software.',
    ),
    _HelpSection(
      title: 'Settings',
      icon: Icons.settings_outlined,
      content:
          'Open the Settings bottom sheet using the gear icon in the top-right app bar. Choose between '
          'System, Dark, or Light appearance to match your working environment; the app starts in Dark '
          'appearance by default. In Tab order, drag and drop tabs to rearrange navigation to match your '
          'workflow. Your custom tab ordering is saved in local device preferences and persists across '
          'restarts.',
    ),
    _HelpSection(
      title: 'Saved data and backup',
      icon: Icons.save_outlined,
      content:
          'All records created in Equipment, Spare Parts, People, Business, Work Order, Messages, '
          'and Application DB are stored locally in device preferences. Tab ordering is also preserved '
          'locally. Clearing app data or uninstalling the application may erase these local records. '
          'It is strongly recommended to periodically export your tables to CSV in Application DB to '
          'maintain independent offline backups.',
    ),
  ];

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text('Help', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text(
        'Guidance and reference for using maintgenance manager.',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      const SizedBox(height: 16),
      for (final section in _sections)
        Card(
          child: ExpansionTile(
            leading: Icon(section.icon),
            title: Text(section.title),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [Text(section.content)],
          ),
        ),
      const SizedBox(height: 8),
      const Text(
        'If you need more help, open Information → Contact to send a question.',
      ),
    ],
  );
}

class _HelpSection {
  const _HelpSection({
    required this.title,
    required this.icon,
    required this.content,
  });

  final String title;
  final IconData icon;
  final String content;
}
