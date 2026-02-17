import 'dart:math';

import 'package:flutter/material.dart';
 /*
import '../style/style.dart';

// ignore: must_be_immutable
class GridViewBasedOnCount extends StatelessWidget {
  GridViewBasedOnCount({super.key, required this.items});
  final List<Widget> items;
  (int, int) getAreaCrossBasedOnIndex(int index, List items) {
    if (items.length == 1) return (2, 4);
    if (items.length == 2) return (2, 2);
    if (items.length == 3) {
      if (index == 0 || index == 2) return (1, 2);
      return (2, 2);
    }
    if (items.length == 4) {
      if (index == 0 || index == 1) return (1, 1);
      if (index == 3) return (1, 2);
      return (2, 2);
    }
    if (items.length == 5) {
      if (index == 0 || index == 1) return (1, 1);
      return (1, 2);
    }
    if (items.length == 6) {
      if (index != 2 && index != 3) return (1, 1);
      return (1, 2);
    }
    return (1, 2);
  }

  List<List<Widget>> list = [];

  void init() {
    list = List.generate(((items.length / 6) + 1).toInt(), (index) => []);
    for (var i = 0; i < items.length; i++) {
      list[i ~/ 6].add(items[i]);
    }
  }

  @override
  Widget build(BuildContext context) {
    init();
    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: [
        for (int j = 0; j < list.length; j++)
          for (int i = 0; i < list[j].length; i++)
            StaggeredGridTile.count(
              crossAxisCellCount: getAreaCrossBasedOnIndex(i, list[j]).$2,
              mainAxisCellCount: getAreaCrossBasedOnIndex(i, list[j]).$1,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors
                        .primaries[Random().nextInt(Colors.primaries.length)],
                    borderRadius: radius(6)),
                child: list[j][i],
              ),
            ),
      ],
    );
  }
}
*/