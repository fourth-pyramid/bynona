import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/service_locator.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../../category_items/service/category_items_service.dart';
import '../../category_items/view/category_items_view.dart';
import '../view_model/category_cubit.dart';
import '../view_model/category_state.dart';

import 'widgets/category_list_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => getIt<CategoryCubit>()..getCategories(),
      child: Scaffold(
        appBar: AppBar(title: Text(localizations.sections_text)),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state.status == CategoryStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.status == CategoryStatus.error) {
                      return Center(
                        child: Text(
                          state.errorMessage ??
                              localizations.error_while_loading_text,
                        ),
                      );
                    }

                    return Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: 6.0.toH,
                        bottom: 12.0.toH,
                      ),
                      child: ListView.builder(
                        itemCount: state.categories.length,
                        itemBuilder: (context, index) {
                          final category = state.categories[index];
                          return CategoryListItem(
                            image: category.imagePath ?? '',
                            title: category.name,
                            onTap: () {
                              navigateWithTransition(
                                context,
                                CategoryItemsView(
                                  fetchType: ItemFetchType.category,
                                  categoryName: category.name,
                                  categoryId: category.id,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
