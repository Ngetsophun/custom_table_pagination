import 'dart:math';
import 'package:flutter/material.dart';

class CustomTablePaginationScrollbar<T> extends StatefulWidget {
  final double rowHeight;
  final List<String> titleHeader;
  final List<Widget> Function(T item) listItem;
  final double columnSpacing;
  final List<T> data; // raw data list
  final ScrollController verticalController;
  final ScrollController horizontalController;
  final Widget? iconFilterHeader;
  final double? borderRadius;

  /// Flex values for columns (proportions)
  final List<int> columnFlex;

  /// Pagination
  final int page;
  final int perPages;

  CustomTablePaginationScrollbar({
    super.key,
    required this.titleHeader,
    required this.listItem,
    required this.columnFlex,
    required this.data,
    this.page = 1,
    this.perPages = 10,
    this.rowHeight = 48,
    this.columnSpacing = 8.0,
    this.iconFilterHeader,
    this.borderRadius,
    ScrollController? verticalController,
    ScrollController? horizontalController,
  }) : assert(
  titleHeader.length == columnFlex.length,
  "Headers and flex values must match",
  ),
        verticalController = verticalController ?? ScrollController(),
        horizontalController = horizontalController ?? ScrollController();

  @override
  State<CustomTablePaginationScrollbar<T>> createState() =>
      _CustomTablePaginationScrollbarState<T>();
}

class _CustomTablePaginationScrollbarState<T>
    extends State<CustomTablePaginationScrollbar<T>> {
  int? _sortColumnIndex;
  bool _isAscending = true;
  late List<T> _sortedData;

  @override
  void initState() {
    super.initState();
    _sortedData = List.from(widget.data);
  }

  ///================ Function Short Data Table =================
  void _onSort(int columnIndex, Comparable Function(T item) getField) {
    setState(() {
      if (_sortColumnIndex == columnIndex) {
        _isAscending = !_isAscending;
      } else {
        _sortColumnIndex = columnIndex;
        _isAscending = true;
      }

      _sortedData.sort((a, b) {
        final aVal = getField(a);
        final bVal = getField(b);
        return _isAscending ? aVal.compareTo(bVal) : bVal.compareTo(aVal);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    ///===== Calculate paginated data
    final start = (widget.page - 1) * widget.perPages;
    final end = min(start + widget.perPages, _sortedData.length);
    final paginatedList = _sortedData.sublist(start, end);

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        const idWidth = 150.0;

        final minTableWidth = idWidth + (widget.titleHeader.length - 1) * 150.0;
        return Scrollbar(
          controller: widget.horizontalController,
          thumbVisibility: true,
          scrollbarOrientation: ScrollbarOrientation.bottom,
          child: SingleChildScrollView(
            controller: widget.horizontalController,
            scrollDirection: Axis.horizontal,
            child: Container(
              padding:  EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius:BorderRadius.circular(widget.borderRadius ?? 16),
                color: Colors.white,
              ),

              width: max(screenWidth, minTableWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///=============  Table Header
                  Container(
                    height: 48,
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 45,
                    ), //50
                    child: Row(
                      children: List.generate(widget.titleHeader.length, (
                          index,
                          ) {
                        final isSorted = _sortColumnIndex == index;
                        return Builder(
                          builder: (context) {
                            if (index == 0) {
                              return SizedBox(
                                width: 110,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: widget.columnSpacing / 2,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.titleHeader[index],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      InkWell(
                                        onTap: () => _onSort(index, (item) {
                                          final row = widget.listItem(
                                            item,
                                          )[index];
                                          if (row is Text) {
                                            return row.data ?? '';
                                          }
                                          return '';
                                        }),
                                        child: Transform.rotate(
                                          angle: isSorted
                                              ? (_isAscending ? 0 : -1.57)
                                              : 3.14, // neutral arrow
                                          child: widget.iconFilterHeader ?? const Icon(Icons.arrow_drop_down, size: 16, color: Colors.blue),

                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                            if (index == widget.titleHeader.length - 1) {
                              return Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: widget.columnSpacing / 2,
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        widget.titleHeader[index],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      InkWell(
                                        onTap: () => _onSort(index, (item) {
                                          final row = widget.listItem(
                                            item,
                                          )[index];
                                          if (row is Text) {
                                            return row.data ?? '';
                                          }
                                          return '';
                                        }),
                                        child: Transform.rotate(
                                          angle: isSorted
                                              ? (_isAscending ? 0 : -1.57)
                                              : 3.14, // neutral arrow
                                          child: widget.iconFilterHeader ??  const Icon(Icons.arrow_drop_down, size: 16, color: Colors.blue),

                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }

                            if (widget.columnFlex[index] == -1) {
                              return Container(
                                  margin: EdgeInsets.only(left: 10),
                                  width: 150,
                                  child: Row(
                                    children: [
                                      Text(
                                        widget.titleHeader[index],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      InkWell(
                                        onTap: () => _onSort(index, (item) {
                                          final row = widget.listItem(
                                            item,
                                          )[index];
                                          if (row is Text) {
                                            return row.data ?? '';
                                          }
                                          return '';
                                        }),
                                        child: Transform.rotate(
                                          angle: isSorted
                                              ? (_isAscending ? 0 : -1.57)
                                              : 3.14, // neutral arrow
                                          child: widget.iconFilterHeader ??  const Icon(Icons.arrow_drop_down, size: 16, color: Colors.blue),

                                        ),
                                      ),
                                    ],
                                  ));

                            }
                            return Expanded(
                              flex: widget.columnFlex[index] == 0
                                  ? 1
                                  : widget.columnFlex[index],
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: widget.columnSpacing / 2,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.titleHeader[index],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(width: 8),

                                      ///========================= Short Icon =========
                                      if (index !=
                                          widget.titleHeader.length - 1)
                                      ///===== skip "Action"
                                        InkWell(
                                          onTap: () => _onSort(index, (item) {
                                            final row = widget.listItem(
                                              item,
                                            )[index];
                                            if (row is Text) {
                                              return row.data ?? '';
                                            }
                                            return '';
                                          }),
                                          child: Transform.rotate(
                                            angle: isSorted
                                                ? (_isAscending ? 0 : -1.57)
                                                : 3.14, // neutral arrow
                                            child: widget.iconFilterHeader ??  const Icon(Icons.arrow_drop_down, size: 16, color: Colors.blue),

                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ),
                  const Divider(height: 1),

                  ///======================  Table Body
                  Expanded(
                    child: Scrollbar(
                      controller: widget.verticalController,
                      thumbVisibility: true,
                      child: ListView.builder(
                        controller: widget.verticalController,
                        itemCount: paginatedList.length,
                        itemBuilder: (context, rowIndex) {
                          final bgColor = rowIndex % 2 == 1
                              ? Colors.white
                              : Colors.grey[200];
                          final row = widget.listItem(
                            paginatedList[rowIndex],
                          );
                          return Container(
                            color: bgColor,
                            height: widget.rowHeight,
                            padding: const EdgeInsets.only(left: 20),
                            child: Row(
                              children: List.generate(row.length, (colIndex) {
                                return Builder(
                                  builder: (context) {
                                    if (colIndex == 0) {
                                      return SizedBox(
                                        width: 110,
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal:
                                            widget.columnSpacing / 2,
                                          ),
                                          child: row[colIndex],
                                        ),
                                      );
                                    }
                                    if (colIndex == row.length - 1) {
                                      return SizedBox(
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal:
                                              widget.columnSpacing / 2,
                                            ),
                                            child: row[colIndex],
                                          ),
                                        ),
                                      );
                                    }
                                    if (widget.columnFlex[colIndex] == -1) {
                                      return Padding(
                                        padding: const EdgeInsets.only(right: 50.0),
                                        child: SizedBox(
                                          child: row[colIndex], // respects Container width
                                        ),
                                      );
                                    }
                                    return Expanded(
                                      flex: widget.columnFlex[colIndex] == 0
                                          ? 1
                                          : widget.columnFlex[colIndex],
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal:
                                          widget.columnSpacing / 2,
                                        ),
                                        child: row[colIndex],
                                      ),
                                    );
                                  },
                                );
                              }),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
