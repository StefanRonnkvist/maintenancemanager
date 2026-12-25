import 'package:material_ui/material_ui.dart';

import 'sortable_data_table.dart';

/// Displays spare-part field headers and rows submitted from the entry form.
class SparePartsTable extends StatelessWidget {
  const SparePartsTable({
    required this.records,
    required this.onRowTap,
    this.leadingColumnLabel,
    super.key,
  });

  final List<List<String>> records;
  final ValueChanged<int> onRowTap;
  final String? leadingColumnLabel;

  static const _columns = [
    'OEM Part Number',
    'OEM Description',
    'Vendor Part Number',
    'Vendor Description',
    'Serial Number',
    'Vendor Name',
    'Location Name',
    'Quantity in Stock',
    'Storage Location',
  ];

  @override
  Widget build(BuildContext context) {
    final columns = [?leadingColumnLabel, ..._columns];
    return SortableDataTable(
      showCheckboxColumn: false,
      dataRowMinHeight: 52,
      dataRowMaxHeight: 80,
      columns: columns,
      rows: records,
      onRowSelected: onRowTap,
      emptyMessage: 'No spare parts added yet.',
    );
  }
}
