import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../view_model/search_cubit.dart';
import '../search_view.dart';
import '../../../../../core/service/service_locator.dart';
import '../../../../../core/utils/navigation_helper.dart';
import '../../../../../core/utils/responsive_helper.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({required this.theme, super.key});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38.toH,
    child: TextField(
      readOnly: true,
      onTap: () => navigateWithTransition(
        context,
        BlocProvider(
          create: (context) => getIt<SearchCubit>(),
          child: const SearchView(),
        ),
      ),
      decoration: InputDecoration(
        hintText: 'البحث في Bynona',
        hintStyle: theme.textTheme.bodyLarge,
        prefixIcon: Icon(Icons.search, size: 25.toW),
        filled: true,
        contentPadding: EdgeInsetsDirectional.symmetric(horizontal: 25.toW),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.toR),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
