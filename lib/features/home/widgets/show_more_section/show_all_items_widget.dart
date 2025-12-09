import 'package:flutter/material.dart';

import 'show_all_button.dart';

class ShowAllItemsWidget extends StatelessWidget {
  const ShowAllItemsWidget({
    required this.text,
    required this.theme,
    super.key,
    this.onPressed,
  });

  final ThemeData theme;
  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 15.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
        ShowAllButton(onPressed: onPressed),
      ],
    ),
  );
}
