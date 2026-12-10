import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Item da grade: [span] = quantas colunas ocupa.
class GridItem {
  const GridItem({required this.child, this.span = 1});
  final Widget child;
  final int span;
}

/// Grade simples: distribui os itens em linhas de [columns] colunas.
/// Os cards de uma mesma linha ficam com a mesma altura; uma linha
/// incompleta é esticada para ocupar a largura toda.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.columns,
    required this.items,
    this.spacing = AppSpacing.grid,
  });

  final int columns;
  final List<GridItem> items;
  final double spacing;

  // Agrupa os itens em linhas respeitando o span de cada um
  List<List<GridItem>> _rows() {
    final rows = <List<GridItem>>[];
    var current = <GridItem>[];
    var used = 0;
    for (final item in items) {
      final span = item.span.clamp(1, columns);
      if (used + span > columns && current.isNotEmpty) {
        rows.add(current);
        current = [];
        used = 0;
      }
      current.add(item);
      used += span;
    }
    if (current.isNotEmpty) rows.add(current);
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var r = 0; r < rows.length; r++) ...[
          if (r > 0) SizedBox(height: spacing),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < rows[r].length; i++) ...[
                  if (i > 0) SizedBox(width: spacing),
                  Expanded(flex: rows[r][i].span.clamp(1, columns), child: rows[r][i].child),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
