import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../view_model/search_cubit.dart';
import '../search_view.dart';
import '../../../../core/service/service_locator.dart';
import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';

class SearchTextField extends StatefulWidget {
  const SearchTextField({required this.theme, super.key});

  final ThemeData theme;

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
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    return SizedBox(
    height: 38.toH,
    child: TextField(
      focusNode: _focusNode,
      readOnly: true,
      onTap: () {
        // Unfocus the current field before navigating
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
        hintText: localizations.search_text('Bynona'),
        hintStyle: widget.theme.textTheme.bodyLarge,
        prefixIcon: Icon(Icons.search, size: 25.toW),
        filled: true,
        contentPadding: EdgeInsetsDirectional.symmetric(horizontal: 25.toW),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            12.toR,
          ), // Your preference for rounded shapes
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
}
