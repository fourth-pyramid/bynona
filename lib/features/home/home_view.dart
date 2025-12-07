import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_loading_indicator.dart';
import 'all_items/view_model/all_products_cubit.dart';
import '../../core/utils/widgets/search_text_field.dart';
import 'all_items/view/all_items_view.dart';
import 'all_items/view_model/all_products_state.dart';
import 'recently_items/view/recenly_arrived_items_view.dart';
import 'recently_items/view_model/recently_items_cubit.dart';
import 'widgets/show_more_section/show_all_button.dart';
import 'widgets/slider_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, this.onShowAllSections});
  final VoidCallback? onShowAllSections;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initCubit();
  }

  Future<void> initCubit() async {
    Future.wait([
      context.read<AllProductsCubit>().fetchProducts(),
      context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50.toH,
        title: SearchTextField(theme: theme),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => Future.wait([
            context.read<AllProductsCubit>().fetchProducts(),
            context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
          ]),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SliderWidget(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0.toW,
                    vertical: 8.toH,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'وصل حديثا',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      ShowAllButton(onPressed: () {}),
                    ],
                  ),
                ),
                RecentlyArrivedItems(theme: theme),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0.toW,
                    vertical: 8.toH,
                  ),
                  child: Text(
                    'تصفح الفئات',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                BlocBuilder<AllProductsCubit, AllProductsState>(
                  builder: (context, state) => Column(
                    children: [
                      AllItems(
                        theme: theme,
                        scrollController: _scrollController,
                        state: state,
                      
                      ),

                      if (state.status == AllProductsStatus.success &&
                          !state.hasReachedMax)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 18.toH),
                          child: CustomLoadingIndicator(
                            color: theme.primaryColor,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
