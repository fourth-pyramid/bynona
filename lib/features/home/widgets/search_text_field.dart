import 'package:flutter/material.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({required this.theme, super.key});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 45,
    child: TextField(
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        hintText: 'البحث في Bynona',
        hintStyle: theme.textTheme.bodyLarge,
        prefixIcon: const Icon(Icons.search, color: Colors.black87, size: 35),
        fillColor: const Color(0xffFFFFFF),
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
