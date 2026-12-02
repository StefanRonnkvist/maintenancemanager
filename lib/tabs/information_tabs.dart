import 'package:material_ui/material_ui.dart';

import '../contact/contact_page.dart';
import '../contact/submissions_csv_page.dart';
import '../widgets/privacy_policy_tab.dart';

/// Groups support contact, app-specific submissions and the privacy policy.
class InformationTabs extends StatelessWidget {
  const InformationTabs({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    child: Column(
      children: [
        const Material(
          color: Colors.transparent,
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.contact_support_outlined), text: 'Contact'),
              Tab(icon: Icon(Icons.receipt_long_outlined), text: 'Submissions'),
              Tab(icon: Icon(Icons.privacy_tip_outlined), text: 'Privacy'),
            ],
          ),
        ),
        // The nested views share this controller created by DefaultTabController.
        Expanded(
          child: TabBarView(
            children: [
              ContactPage(
                serverUri: Uri.https('stefanronnkvist.com', '/contact'),
                showAppBar: false,
                wrapInScaffold: false,
              ),
              SubmissionsCsvCardsView(),
              // The parent already labels the section, so skip the duplicate heading.
              const PrivacyPolicyTab(
                usePageScaffold: false,
                showHeading: false,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
