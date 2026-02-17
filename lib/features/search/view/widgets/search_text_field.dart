import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/locator.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../view_model/search_cubit.dart';
import '../search_view.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({super.key});

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38.toH,
    child: TextField(
      focusNode: _focusNode,
      readOnly: true,
      onTap: () {
        _focusNode.unfocus();
        navigateWithTransition(
          context,
          BlocProvider(
            create: (context) => getIt<SearchCubit>(),
            child: const SearchView(),
          ),
        );
      },
      decoration: InputDecoration(
        hintText: context.l10n.search_text('Bynona'),
        hintStyle: context.textTheme.bodyLarge,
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
