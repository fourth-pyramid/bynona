import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../model/product_details_response.dart';
import 'stars_widget.dart';

class ProductReviewsSection extends StatelessWidget {
  const ProductReviewsSection({required this.reviews, super.key});

  final List<ProductReview> reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    String formatDate(String date) {
      final DateTime parsedDate = DateTime.parse(date);
      return '${parsedDate.day.toString().padLeft(2, '0')}/'
          '${parsedDate.month.toString().padLeft(2, '0')}/'
          '${parsedDate.year}';
    }

    if (reviews.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.toW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.toH),
            Text(
              localizations.no_reviews_yet_text,
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Container(
              margin: EdgeInsets.only(bottom: 12.toH),
              padding: EdgeInsets.all(12.toW),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(8.toR),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// user name + rate
                  Row(
                    children: [
                      Text(
                        '${review.user.firstName} ${review.user.lastName}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      StarsWidget(rate: review.rate),
                    ],
                  ),

                  SizedBox(height: 8.toH),

                  /// comment
                  if (review.comment.isNotEmpty)
                    Text(review.comment, style: theme.textTheme.bodyMedium),

                  /// date
                  Text(
                    formatDate(review.createdAt),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
