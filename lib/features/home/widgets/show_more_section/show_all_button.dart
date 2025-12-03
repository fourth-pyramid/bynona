import 'package:flutter/material.dart';

class ShowAllButton extends StatelessWidget {
  const ShowAllButton({super.key, this.onPressed});

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) => ElevatedButton.icon(
    iconAlignment: IconAlignment.end,
    onPressed: onPressed,
    icon: const Icon(Icons.arrow_forward_ios),
    label: const Text('عرض الكل'),
  );
}
