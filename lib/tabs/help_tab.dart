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
          'Use the tabs along the top to move between Equipment, Spare Parts, Work Order, '
          'People, Business, Information, Message, Application DB, and Help. The tab bar shares '
          'space evenly and scrolls sideways when the screen is too narrow for every label. '
          'Forms start collapsed; tap a form header to expand or fold it. Tap a row in a saved '
          'table to load it for editing. Settings (top-right gear) sets System, Dark, or Light '
          'appearance and the tab order: the app always starts on Application DB in Dark '
          'appearance, and a custom tab order is saved on the device. The Privacy Policy button '
          'next to Settings opens the policy in a dialog without leaving the current tab.',
    ),
    _HelpSection(
      title: 'Equipment',
      icon: Icons.precision_manufacturing_outlined,
      content:
          'Expand Add equipment to create records. Pick an equipment category and equipment name '
          'from the bundled lists, or type a custom value. Link each record to a saved business and one '
          'of its locations, and record the local name and number, manufacturer, model, serial number, '
          'maintenance manual, and publisher. Four optional subsections (Subsection 1-4), each with '
          'the same fields, hold further details. Tap Add Equipment (or Update Equipment when '
          'editing) to save locally. Tap a row in the equipment table to load its fields; sort any '
          'column and type in the filter row to narrow the list.',
    ),
    _HelpSection(
      title: 'Spare Parts',
      icon: Icons.build_outlined,
      content:
          'Expand Add spare parts to enter OEM and vendor part numbers and descriptions, serial '
          'numbers (comma or newline separated), quantity in stock, and storage location. Pick a '
          'Vendor name from your saved businesses marked Vendor, then one of that vendor\'s '
          'locations. Tap a saved part to edit it; matching people at that vendor location appear in '
          'the form, and tapping a contact opens Message with that person, a subject, and the part '
          'details prefilled.',
    ),
    _HelpSection(
      title: 'Work Order',
      icon: Icons.assignment_outlined,
      content:
          'Expand Work order details, then pick a saved business and one of its locations. '
          'Location Address, Location Direct Phone Number, and Location Airports fill in from '
          'that location. Equipment saved at the chosen business and location is listed for '
          'selection; matching on-site people and people at Principle businesses are shown below, '
          'choose a Component Category and Component, and enter Notes. Save Work Order creates a '
          'numbered local record (DDMMYYYY-N). Open a row in Saved Work Orders or Completed Work '
          'Orders to edit, print, mark complete, or reopen it. Print Work Order renders a PDF on '
          'your device and opens the system print dialog (including Save as PDF) without sending '
          'data anywhere. Work orders can also be exported or imported as CSV in Application DB.',
    ),
    _HelpSection(
      title: 'People and Business',
      icon: Icons.people_outline,
      content:
          'People track contact details: name, title, address, direct phone and extension, cell '
          'phone, email, nearest airport, business and location association, and a Remote Work '
          'checkbox. Businesses are Customer, Vendor, or Principle, each with a company address, '
          'direct phone, nearest airport, and up to four branch locations (each with its own name, '
          'address, direct phone, and nearest airport). Use Add Airport to add a new airport to the '
          'selectable list at any time. Saved people and businesses supply the options in '
          'Equipment, Spare Parts, Work Order, and Message. Sort columns and use filter boxes to '
          'find rows quickly; tap a row to load it for editing.',
    ),
    _HelpSection(
      title: 'Message',
      icon: Icons.message_outlined,
      content:
          'Compose emails using contacts stored in People. Filter the To and Cc pickers by business '
          'and location; Principle-business contacts are chosen separately and added to Cc. Enter a '
          'subject and body, then tap Send. The app saves the composition locally in Messages history '
          'and opens your system email app through a mailto link; Maintenance Manager does not send '
          'emails or confirm delivery. Tap a saved message in the table and confirm Delete to remove '
          'it. Message history can be backed up or imported as CSV in Application DB.',
    ),
    _HelpSection(
      title: 'Application DB and CSV',
      icon: Icons.table_view_outlined,
      content:
          'Application DB opens first on startup. The Local application records list holds '
          'key/value entries (Name / key and Value). The Table selector chooses Equipment, Spare '
          'Parts, People, Business, Work Order, or Messages for the CSV actions: Import CSV, Export '
          'CSV, Share example CSV template, Share blank CSV template, and Delete all records in '
          'selected table, plus Delete all application records for the key/value list. Imports '
          'require headers that match that table\'s template and add valid rows above '
          'existing records; review your CSV to avoid duplicates. On Web, CSV export opens the '
          'browser share sheet; on desktop and mobile, it opens the system save dialog. On startup '
          'the app reports its app identity and build metadata (developer name, app name, package '
          'name, build date) to the developer website; it never sends your locally stored records. '
          'Deletions cannot be undone.',
    ),
    _HelpSection(
      title: 'Information',
      icon: Icons.contact_support_outlined,
      content:
          'The Information tab has two subtabs. Contact sends your name, email, question, app and '
          'package version, and basic device/platform diagnostics to support. Submissions downloads '
          'the published responses CSV from the support server and shows only entries for this app '
          'package. Both use the internet. Do not include passwords or other sensitive credentials in '
          'a support message.',
    ),
    _HelpSection(
      title: 'Privacy Policy',
      icon: Icons.privacy_tip_outlined,
      content:
          'The Privacy Policy button in the top-right app bar opens the policy in a dialog over the '
          'current tab, with no network request. The dialog shows an App information tile (programmer, '
          'package name, version, and date updated) followed by the Information Collection, Data '
          'Storage, Third-Party Services, Warranty Disclaimer, and Policy Changes sections. Close it '
          'to return to the app; the selected tab never changes.',
    ),
    _HelpSection(
      title: 'Settings',
      icon: Icons.settings_outlined,
      content:
          'Open the Settings bottom sheet from the gear icon in the top-right app bar. Pick System, '
          'Dark, or Light appearance; the app starts in Dark. In Tab order, drag a tab\'s handle to '
          'rearrange navigation. Custom tab order is saved in local device preferences and persists '
          'across restarts; the app still opens on Application DB.',
    ),
    _HelpSection(
      title: 'Saved data and backup',
      icon: Icons.save_outlined,
      content:
          'Records from Equipment, Spare Parts, People, Business, Work Order, Messages, and '
          'Application DB are stored locally in device preferences, along with tab order and custom '
          'airports. Clearing app data or uninstalling can erase these records. Export your tables to '
          'CSV in Application DB regularly to keep independent offline backups.',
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
