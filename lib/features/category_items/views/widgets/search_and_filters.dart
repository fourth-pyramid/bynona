import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/category_items/views/widgets/filter_widget.dart';
import 'package:bynona/features/category_items/views/widgets/sort_by_widget.dart';
import 'package:bynona/features/search/view/widgets/search_text_field.dart';
import 'package:flutter/material.dart';

class SearchAndFilters extends StatelessWidget {
  const SearchAndFilters({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      // Search Field
      Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.toW, 12.toH, 16.toW, 0),
        child: Material(
          elevation: 3,
          borderRadius: BorderRadius.circular(12.toR),
          shadowColor: Colors.black.withAlpha((0.2 * 255).toInt()),
          child: const SearchTextField(),
        ),
      ),

      // Filters & Sort Row
      Padding(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 16.toW,
          vertical: 10.toH,
        ),
        child: Row(
          children: [
            const FilterWidget(),
            Container(
              width: 1,
              height: 28.toH,
              color: Colors.grey.withAlpha((0.5 * 255).toInt()),
              margin: EdgeInsetsDirectional.symmetric(horizontal: 8.toW),
            ),
            const SortWidget(),
          ],
        ),
      ),
    ],
  );
}
