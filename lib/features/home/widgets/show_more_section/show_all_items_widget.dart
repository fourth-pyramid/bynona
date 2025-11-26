import 'package:flutter/material.dart';

import 'show_all_button.dart';

class ShowAllItemsWidget extends StatelessWidget {
  const ShowAllItemsWidget({
    required this.text,
    required this.theme,
    required this.size,
    super.key,
    this.onPressed,
  });

  final ThemeData theme;
  final Size size;
  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
        ShowAllButton(size: size, onPressed: onPressed),
      ],
    ),
  );
}
