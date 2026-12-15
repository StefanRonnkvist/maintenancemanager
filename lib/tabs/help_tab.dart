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
          'Work Order, People, Business, Information, Message, Application DB, and Help. '
          'The top tab bar distributes space evenly across tabs; when the '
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
          'Expand Add equipment to create records. Choose an equipment category and equipment name '
          'from bundled lists, or type a custom value. Associate each record with a saved business '
          'and one of its locations, and record the local name and number, manufacturer, model, '
          'serial number, maintenance manual, and publisher. Expand any of the four optional '
          'subsections for detailed equipment notes. Tap Add Equipment (or Update Equipment when '
          'editing) to save to local storage. Tap any row in the sortable equipment table to load '
          'and edit its fields.',
    ),
    _HelpSection(
      title: 'Spare Parts',
      icon: Icons.build_outlined,
      content:
          'Expand Add spare parts to enter OEM and vendor part numbers and descriptions, '
          'serial numbers (comma or newline separated), stock quantity, and physical storage '
          'location. Choose a Vendor name from your saved businesses marked Vendor, then choose '
          'one of that vendor\'s locations. Tap any saved part to edit it; matching people at that '
          'vendor location are listed automatically while editing. Tapping a matching contact opens '
          'the Message tab with that person, a subject, and the part details prefilled.',
    ),
    _HelpSection(
      title: 'Work Order',
      icon: Icons.assignment_outlined,
      content:
          'Expand Work order details, then select a saved business and one of its locations to '
          'display the location\'s address, direct phone, and nearest airport. Select equipment '
          'associated with that business and location, review on-site contacts and Principle-business '
          'people, choose a component category and component, and enter notes. Save Work Order creates '
          'a numbered local record. Open a row in Saved Work Orders or Completed Work Orders to edit, '
          'mark complete, or reopen it. Print Work Order renders a PDF on your device and opens the '
          'system print dialog (including Save as PDF) without transmitting data externally. Work '
          'orders can also be exported or imported in Application DB.',
    ),
    _HelpSection(
      title: 'People and Business',
      icon: Icons.people_outline,
      content:
          'People records track contact details: name, title, address, direct phone and extension, '
          'cell phone, email address, nearest airport, business and location association, and a Remote '
          'Work checkbox. Business records are categorized as Customer, Vendor, or Principle, each with '
          'a company address, direct phone, nearest airport, and up to four branch locations that each '
          'have their own name, address, direct phone, and nearest airport. Use Add Airport to add new '
          'airports to the selectable list at any time. Saved people and businesses automatically '
          'populate options in Equipment, Spare Parts, Work Order, and Message.',
    ),
    _HelpSection(
      title: 'Message',
      icon: Icons.message_outlined,
      content:
          'Compose emails quickly using contacts stored in People. Filter To and Cc recipient '
          'options by business and location; contacts associated with Principle businesses are '
          'selected separately and appended to Cc. Enter your subject and body, then tap Send. '
          'The app saves the composition locally in Messages history and opens your system email '
          'client via a mailto link; Maintenance Manager does not send emails directly or confirm '
          'delivery. Tap a saved message in the table and confirm Delete to remove it. Message '
          'history can be backed up or imported as CSV in Application DB.',
    ),
    _HelpSection(
      title: 'Application DB and CSV',
      icon: Icons.table_view_outlined,
      content:
          'Application DB opens first on startup. The Local application records section lets you '
          'create, edit, and delete arbitrary key/value entries (name/key and value). Use the Table '
          'selector to choose Equipment, Spare Parts, People, Business, Work Order, or Messages for '
          'CSV import and export. Use the Blank Template or Example Template buttons to inspect the '
          'expected column schema for the selected table. When importing CSV files, the headers must '
          'match the selected table template, and valid rows are added above existing records; review '
          'your CSV beforehand to avoid duplicates. On Web, CSV export opens the browser share dialog; '
          'on desktop and mobile, it opens the system save dialog. On startup the app also reports '
          'its app identity/build metadata (developer name, app name, package name and build date) to the '
          'developer website; it never sends your locally stored records. Use the delete-all buttons '
          'with care, as deletions cannot be undone.',
    ),
    _HelpSection(
      title: 'Information',
      icon: Icons.contact_support_outlined,
      content:
          'The Information tab provides two subtabs: Contact and Submissions. Contact sends your '
          'name, email, question, app/package version, and basic device/platform diagnostics to support. '
          'Submissions downloads the published response CSV from the support server and shows entries '
          'for this app package. These features require an internet connection. Do not include passwords '
          'or other sensitive credentials in a support message.',
    ),
    _HelpSection(
      title: 'Settings',
      icon: Icons.settings_outlined,
      content:
          'Open the Settings bottom sheet using the gear icon in the top-right app bar. Choose between '
          'System, Dark, or Light appearance to match your working environment; the app starts in Dark '
          'appearance by default. In Tab order, drag the handle on a tab to rearrange navigation to '
          'match your workflow. Your custom tab ordering is saved in local device preferences and '
          'persists across restarts; the app still opens on Application DB.'
    ),
    _HelpSection(
      title: 'Saved data and backup',
      icon: Icons.save_outlined,
      content:
          'All records created in Equipment, Spare Parts, People, Business, Work Order, Messages, '
          'and Application DB are stored locally in device preferences. Tab ordering and custom airports '
          'are also preserved locally. Clearing app data or uninstalling the application may erase these '
          'local records. It is strongly recommended to periodically export your tables to CSV in '
          'Application DB to maintain independent offline backups.',
    ),
  ];

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text('Help', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text(
        'Guidance and reference for using Maintenance Manager.',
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
