import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import 'all_items/repo/all_products_repo.dart';
import 'all_items/service/all_products_service.dart';
import 'all_items/view_model/all_products_cubit.dart';
import '../../core/utils/widgets/search_text_field.dart';
import 'all_items/view/all_items_view.dart';
import 'recently_items/repo/recently_items_repo.dart';
import 'recently_items/service/recently_items_service.dart';
import 'recently_items/view/recenly_arrived_items_view.dart';
import 'recently_items/view_model/recently_items_cubit.dart';
import 'widgets/show_more_section/show_all_items_widget.dart';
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AllProductsCubit(
            repository: AllProductsRepo(service: AllProductsService()),
          )..fetchProducts(),
        ),
        BlocProvider(
          create: (context) => RecentlyItemsCubit(
            repository: RecentlyItemsRepo(service: RecentlyItemsService()),
          )..fetchRecentlyItems(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 50.toH,
          title: SearchTextField(theme: theme),
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.toH),
              const SliderWidget(),
              SizedBox(height: 10.toH),
              ShowAllItemsWidget(
                theme: theme,
                text: 'وصل حديثاً',
                onPressed: () {},
              ),
              RecentlyArrivedItems(theme: theme),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'تصفح الفئات',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              SizedBox(height: 15.toH),
              AllItems(theme: theme, scrollController: _scrollController),
            ],
          ),
        ),
      ),
    );
  }
}
