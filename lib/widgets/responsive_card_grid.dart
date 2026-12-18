import 'package:material_ui/material_ui.dart';

/// Arranges [children] into rows of equal-height cards.
///
/// The number of columns adapts to the available width, and cards in the same
/// row are stretched to equal height with [IntrinsicHeight].
class ResponsiveCardGrid extends StatelessWidget {
  const ResponsiveCardGrid({
    super.key,
    required this.children,
    this.spacing = 20,
    this.maxColumns = 3,
    this.minColumnWidth = 300,
  });

  final List<Widget> children;
  final double spacing;
  final int maxColumns;
  final double minColumnWidth;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return SizedBox.shrink();

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final int columns = (width / minColumnWidth)
            .floor()
            .clamp(1, maxColumns);

        if (columns == 1 || children.length == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (int i = 0; i < children.length; i++) ...<Widget>[
                if (i > 0) SizedBox(height: spacing),
                children[i],
              ],
            ],
          );
        }

        final List<Widget> rows = <Widget>[];
        for (int start = 0; start < children.length; start += columns) {
          final List<Widget> rowChildren = <Widget>[];
          for (int col = 0; col < columns; col++) {
            final int index = start + col;
            rowChildren.add(
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: col == columns - 1 ? 0 : spacing,
                  ),
                  child: index < children.length
                      ? children[index]
                      : SizedBox.shrink(),
                ),
              ),
            );
          }

          if (rows.isNotEmpty) rows.add(SizedBox(height: spacing));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: rowChildren,
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}
