import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/categories/viewmodels/category_cubit.dart';
import 'package:bynona/features/categories/viewmodels/category_state.dart';
import 'package:bynona/features/categories/views/widgets/category_list_item.dart';
import 'package:bynona/features/category_items/services/category_items_service.dart';
import 'package:bynona/features/category_items/views/category_items_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  @override
  void initState() {
    unawaited(context.read<CategoryCubit>().getCategories());
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.sections_text)),
    body: SafeArea(
      child: InternetStateManager(
        onRestoreInternetConnection: () {
          unawaited(context.read<CategoryCubit>().getCategories());
        },
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
                  if (state.status == RequestStatus.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.status == RequestStatus.failure) {
                    return Center(
                      child: Text(
                        state.errorMessage ??
                            context.l10n.error_while_loading_text,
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
                            unawaited(
                              navigateWithTransition<void>(
                                context,
                                CategoryItemsView(
                                  fetchType: ItemFetchType.category,
                                  categoryName: category.name,
                                  categoryId: category.id,
                                ),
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
