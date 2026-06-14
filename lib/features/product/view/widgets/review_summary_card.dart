import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class ReviewSummaryCard extends StatelessWidget {
  const ReviewSummaryCard({
    required this.averageRating,
    required this.distribution,
    required this.totalReviews,
    super.key,
  });

  final double averageRating;
  final Map<int, int> distribution;
  final int totalReviews;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.toW),
        child: Row(
          children: [
            /// Bars section
            Expanded(
              flex: 3,
              child: Column(
                children: [5, 4, 3].map((star) {
                  final count = distribution[star] ?? 0;
                  final percentage = totalReviews == 0
                      ? 0.0
                      : count / totalReviews;
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 4.toH),
                    child: Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4.toR),
                            child: LinearProgressIndicator(
                              value: percentage,
                              minHeight: 8.toH,
                              backgroundColor: isDark
                                  ? Colors.grey[800]
                                  : Colors.grey[300],
                            ),
                          ),
                        ),
                        SizedBox(width: 12.toW),
                        Text(
                          _toArabicNumber(star, context),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(width: 24.toW),

            /// Rating section
            Column(
              children: [
                Text(
                  _toArabicNumber(averageRating, context, decimal: true),
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                    height: 1,
                  ),
                ),
                SizedBox(height: 8.toH),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 1.toW),
                      child: Icon(
                        index < averageRating.round()
                            ? Icons.star
                            : Icons.star_border,
                        color: theme.primaryColor,
                        size: 16.toW,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _toArabicNumber(
    num number,
    BuildContext context, {
    bool decimal = false,
  }) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    if (!isArabic) {
      return decimal ? number.toStringAsFixed(1) : number.toString();
    }

    final s = decimal ? number.toStringAsFixed(1) : number.toString();
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '.'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩', ','];

    var result = s;
    for (var i = 0; i < english.length; i++) {
      result = result.replaceAll(english[i], arabic[i]);
    }
    return result;
  }
}
