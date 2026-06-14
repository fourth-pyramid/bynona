import 'package:bynona/core/utils/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryItemsEmptyState extends StatelessWidget {
  const CategoryItemsEmptyState({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        Icons.production_quantity_limits,
        size: 100.sp,
        color: Colors.grey.shade400,
      ),
      SizedBox(height: 16.h),
      Text(
        context.l10n.empty_category_items_title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade600,
        ),
      ),
      SizedBox(height: 8.h),
      Text(
        context.l10n.empty_category_items_message,
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade500),
      ),
    ],
  );
}
