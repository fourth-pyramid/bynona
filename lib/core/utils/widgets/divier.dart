import 'package:flutter/material.dart';

class CustomDivier extends StatelessWidget {
  const   CustomDivier({super.key});

  @override
  Widget build(BuildContext context) => Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Divider(thickness: 1, color: Colors.grey.shade300),
            ),
          );
}