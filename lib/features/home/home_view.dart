import 'package:flutter/material.dart';

import 'widgets/categories/categories_list_view.dart';
import 'widgets/products/products_list_view.dart';
import '../../core/utils/widgets/search_text_field.dart';
import 'widgets/show_more_section/show_all_items_widget.dart';
import 'widgets/slider_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, this.onShowAllSections, });
  final VoidCallback? onShowAllSections;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        toolbarHeight: size.height * 0.09,
        title: SearchTextField(theme: theme),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: size.height * 0.02),
            SliderWidget(size: size),
            SizedBox(height: size.height * 0.015),
            ShowAllItemsWidget(
              theme: theme,
              size: size,
              text: 'الأقسام الرئيسية',
              onPressed: () {
                onShowAllSections?.call();
              },
            ),
            SizedBox(height: size.height * 0.015),
            CategoriesListView(theme: theme, height: size.height * 0.1),
            SizedBox(height: size.height * 0.015),
            ShowAllItemsWidget(
              theme: theme,
              size: size,
              text: 'وصل حديثاً',
              onPressed: () {},
            ),
            SizedBox(height: size.height * 0.015),
            ProductsListView(
              theme: theme,
              height: size.height * 0.35,
              size: size,
            ),
          ],
        ),
      ),
    );
  }
}
