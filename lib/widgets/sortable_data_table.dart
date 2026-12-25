import 'package:material_ui/material_ui.dart';

/// DataTable with sortable columns, optional per-column filters, and a single
/// scroll/empty-state shell shared by every record tab.
///
/// Column filters and sorting are internal; use [onColumnSort] only when the
/// caller owns the sort order (the equipment table does).
class SortableDataTable extends StatefulWidget {
  const SortableDataTable({
    required this.columns,
    required this.rows,
    this.sortValues,
    this.showCheckboxColumn = false,
    this.dataRowMinHeight,
    this.dataRowMaxHeight,
    this.sortColumnIndex,
    this.sortAscending = true,
    this.onRowTap,
    this.onRowSelected,
    this.onColumnSort,
    this.rowColors,
    this.enableFiltering = true,
    this.selectedRows = const {},
    this.emptyMessage,
    super.key,
  });

  final List<String> columns;
  final List<List<String>> rows;
  final List<List<String>>? sortValues;
  final bool showCheckboxColumn;
  final double? dataRowMinHeight;
  final double? dataRowMaxHeight;
  final int? sortColumnIndex;
  final bool sortAscending;
  final ValueChanged<int>? onRowTap;
  final ValueChanged<int>? onRowSelected;
  final void Function(int columnIndex, bool ascending)? onColumnSort;
  final List<Color?>? rowColors;
  final bool enableFiltering;
  final Set<int> selectedRows;

  /// Shown under the header when [rows] is empty; null hides the message.
  final String? emptyMessage;

  @override
  State<SortableDataTable> createState() => _SortableDataTableState();
}

class _SortableDataTableState extends State<SortableDataTable> {
  late List<int> _order;
  late List<TextEditingController> _filterControllers;
  int? _sortColumnIndex;
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _order = _identityOrder(widget.rows.length);
    _filterControllers = _createFilterControllers(widget.columns.length);
  }

  List<int> _identityOrder(int length) =>
      List.generate(length, (index) => index);

  List<TextEditingController> _createFilterControllers(int count) =>
      List.generate(
        count,
        (_) => TextEditingController()..addListener(_onFilterChanged),
      );

  void _onFilterChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final controller in _filterControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant SortableDataTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.columns.length != widget.columns.length) {
      for (final controller in _filterControllers) {
        controller.removeListener(_onFilterChanged);
        controller.dispose();
      }
      _filterControllers = _createFilterControllers(widget.columns.length);
    }
    if (oldWidget.rows != widget.rows ||
        oldWidget.sortValues != widget.sortValues) {
      _order = _identityOrder(widget.rows.length);
    }
  }

  void _sort(int columnIndex, bool ascending) {
    final values = widget.sortValues ?? widget.rows;
    String cell(int row) =>
        columnIndex < values[row].length ? values[row][columnIndex] : '';
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
      _order.sort((left, right) {
        final leftValue = cell(left);
        final rightValue = cell(right);
        final leftNumber = num.tryParse(leftValue);
        final rightNumber = num.tryParse(rightValue);
        final comparison = leftNumber != null && rightNumber != null
            ? leftNumber.compareTo(rightNumber)
            : leftValue.toLowerCase().compareTo(rightValue.toLowerCase());
        return ascending ? comparison : -comparison;
      });
    });
  }

  List<int> _visibleOrder() {
    final filters = [
      for (var column = 0; column < widget.columns.length; column++)
        _filterControllers[column].text.trim().toLowerCase(),
    ];
    return _order.where((rowIndex) {
      final values = widget.rows[rowIndex];
      return filters.indexed.every((entry) {
        final (column, filter) = entry;
        if (filter.isEmpty) return true;
        final value = column < values.length ? values[column] : '';
        return value.toLowerCase().contains(filter);
      });
    }).toList();
  }

  Widget _headerCell(int index) => widget.enableFiltering
      ? SizedBox(
          width: 150,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.columns[index]),
              SizedBox(
                height: 32,
                child: TextField(
                  controller: _filterControllers[index],
                  decoration: const InputDecoration(
                    hintText: 'Filter',
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 6),
                    border: UnderlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
        )
      : Text(widget.columns[index]);

  @override
  Widget build(BuildContext context) {
    final visibleOrder = _visibleOrder();
    final sortIndex = widget.sortColumnIndex ?? _sortColumnIndex;
    final table = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: widget.showCheckboxColumn,
        headingRowColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
        dataRowMinHeight: widget.dataRowMinHeight,
        dataRowMaxHeight: widget.dataRowMaxHeight,
        sortColumnIndex: sortIndex,
        sortAscending: widget.sortColumnIndex == null
            ? _sortAscending
            : widget.sortAscending,
        columns: [
          for (var index = 0; index < widget.columns.length; index++)
            DataColumn(
              label: _headerCell(index),
              onSort: (column, ascending) {
                _sort(column, ascending);
                widget.onColumnSort?.call(column, ascending);
              },
            ),
        ],
        rows: [
          for (final rowIndex in visibleOrder)
            DataRow(
              selected: widget.selectedRows.contains(rowIndex),
              color: widget.rowColors == null
                  ? null
                  : WidgetStatePropertyAll(
                      rowIndex < widget.rowColors!.length
                          ? widget.rowColors![rowIndex]
                          : null,
                    ),
              onSelectChanged: _rowTapCallback(rowIndex),
              cells: [
                for (var column = 0; column < widget.columns.length; column++)
                  DataCell(Text(_cellText(rowIndex, column))),
              ],
            ),
        ],
      ),
    );
    final emptyMessage = widget.emptyMessage;
    if (widget.rows.isNotEmpty || emptyMessage == null) return table;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        table,
        Padding(
          padding: const EdgeInsets.all(20),
          child: Center(child: Text(emptyMessage)),
        ),
      ],
    );
  }

  String _cellText(int rowIndex, int column) {
    final row = widget.rows[rowIndex];
    return column < row.length ? row[column] : '';
  }

  void Function(bool?)? _rowTapCallback(int rowIndex) {
    final onRowSelected = widget.onRowSelected;
    final onRowTap = widget.onRowTap;
    if (onRowSelected != null) return (_) => onRowSelected(rowIndex);
    if (onRowTap != null) return (_) => onRowTap(rowIndex);
    return null;
  }
}
