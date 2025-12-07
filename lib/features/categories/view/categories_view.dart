import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import 'category_items/view/category_items_view.dart';

import '../repo/category_repo.dart';
import '../service/category_service.dart';
import '../view_model/category_cubit.dart';
import '../view_model/category_state.dart';
import 'widgets/category_list_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        CategoryCubit(repository: CategoryRepo(service: CategoryService()))
          ..getCategories(),
    child: Scaffold(
      appBar: AppBar(title: const Center(child: Text('الأقسام'))),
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
                        state.errorMessage ?? "حدث خطأ أثناء التحميل",
                      ),
                    );
                  }

                  return Padding(
                    padding: EdgeInsets.only(top: 6.0.toH, bottom: 12.0.toH),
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
                                categoryName: category.name,
                                categoryId: category.id,
                                isRecently: false,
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
