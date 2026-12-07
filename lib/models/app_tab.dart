import 'package:material_ui/material_ui.dart';

/// Ordered top-level app pages; AppTab.values must match MainTabPage's children.
enum AppTab {
  equipment,
  spareParts,
  workOrder,
  people,
  business,
  information,
  message,
  applicationDb,
  help,
  privacy,
}

/// Presentation metadata used to render a tab's title and icon consistently.
extension AppTabPresentation on AppTab {
  String get label => switch (this) {
    AppTab.equipment => 'Equipment',
    AppTab.spareParts => 'Spare Parts',
    AppTab.workOrder => 'Work Order',
    AppTab.people => 'People',
    AppTab.business => 'Business',
    AppTab.information => 'Information',
    AppTab.message => 'Message',
    AppTab.applicationDb => 'Application DB',
    AppTab.help => 'Help',
    AppTab.privacy => 'Privacy',
  };

  IconData get icon => switch (this) {
    AppTab.equipment => Icons.precision_manufacturing_outlined,
    AppTab.spareParts => Icons.build_outlined,
    AppTab.workOrder => Icons.assignment_outlined,
    AppTab.people => Icons.people_outline,
    AppTab.business => Icons.business_outlined,
    AppTab.information => Icons.contact_support_outlined,
    AppTab.message => Icons.message_outlined,
    AppTab.applicationDb => Icons.storage_outlined,
    AppTab.help => Icons.help_outline,
    AppTab.privacy => Icons.privacy_tip_outlined,
  };
}
