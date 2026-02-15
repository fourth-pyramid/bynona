import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../../category_items/services/category_items_service.dart';
import '../../category_items/views/category_items_view.dart';
import '../models/category.dart';
import '../viewmodels/category_cubit.dart';
import '../viewmodels/category_state.dart';
import 'widgets/category_list_item.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  @override
  void initState() {
    context.read<CategoryCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.sections_text)),
      body: SafeArea(
        child: InternetStateManager(
          onRestoreInternetConnection: () {
            context.read<CategoryCubit>().getCategories();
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
                          final Category category = state.categories[index];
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
