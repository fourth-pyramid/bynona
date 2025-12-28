import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../model/product_details_response.dart';
import 'review_summary_card.dart';
import 'stars_widget.dart';

class ProductReviewsSection extends StatelessWidget {
  const ProductReviewsSection({required this.product, super.key});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final reviews = product.reviews ?? [];

    if (reviews.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.toW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
        ReviewSummaryCard(
          averageRating: product.averageRating,
          distribution: product.ratingDistribution,
          totalReviews: product.reviewsCount,
        ),
      ],
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.review, required this.theme});

  final ProductReview review;
  final ThemeData theme;

  String formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    return '${parsedDate.day.toString().padLeft(2, '0')}/'
        '${parsedDate.month.toString().padLeft(2, '0')}/'
        '${parsedDate.year}';
  }

  @override
  Widget build(BuildContext context) => Container(
    margin: EdgeInsets.only(bottom: 12.toH),
    padding: EdgeInsets.all(12.toW),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(8.toR),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if ((review.user?.firstName.isNotEmpty ?? false) ||
                (review.user?.lastName.isNotEmpty ?? false))
              Text(
                '${review.user?.firstName ?? ''} ${review.user?.lastName ?? ''}'
                    .trim(),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            const Spacer(),
            StarsWidget(rate: review.rate),
          ],
        ),
        SizedBox(height: 8.toH),
        if (review.comment.isNotEmpty)
          Text(review.comment, style: theme.textTheme.bodyMedium),
        if (review.createdAt != null)
          Text(
            formatDate(review.createdAt!),
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
      ],
    ),
  );
}

class AllReviewsSheet extends StatelessWidget {
  const AllReviewsSheet({required this.product, super.key});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sortedReviews = List<ProductReview>.from(product.reviews ?? [])
      ..sort((a, b) {
        if (a.createdAt == null) return 1;
        if (b.createdAt == null) return -1;
        return b.createdAt!.compareTo(a.createdAt!);
      });

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final reviewsTitle = isArabic ? 'المراجعات' : 'Reviews';

    return Container(
      padding: EdgeInsets.all(16.toW),
      height: MediaQuery.of(context).size.height * 0.8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$reviewsTitle (${product.reviewsCount})',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          SizedBox(height: 16.toH),
          Expanded(
            child: ListView.builder(
              itemCount: sortedReviews.length,
              itemBuilder: (context, index) =>
                  _ReviewItem(review: sortedReviews[index], theme: theme),
            ),
          ),
        ],
      ),
    );
  }
}
