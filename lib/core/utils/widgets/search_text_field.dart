import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({required this.theme, super.key});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38.toH,
    child: TextField(
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        hintText: 'البحث في Bynona',
        hintStyle: theme.textTheme.bodyLarge,
        prefixIcon: Icon(Icons.search, color: Colors.black87, size: 25.toW),
        fillColor: const Color(0xffFFFFFF),
        filled: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 25.toW),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.toR),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
