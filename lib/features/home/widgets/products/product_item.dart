import 'package:flutter/material.dart';

import '../../../../core/utils/widgets/custom_button.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    required this.maxLines,
    required this.size,
    required this.theme,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.image,
    required this.description,
    required this.onTap,
    super.key,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String image;
  final ThemeData theme;
  final String description;
  final VoidCallback onTap;
  final Size size;
  final int maxLines;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size.width * 0.45,
    child: Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// الخصم + المفضلة
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.yellow[700],
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'خصم 10%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {},
                    child: const Icon(Icons.favorite_border, size: 28),
                  ),
                ],
              ),
            ),

            /// صورة المنتج
            Container(
              height: size.height * 0.12,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            /// باقي التفاصيل + زرار ثابت في الآخر
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: size.height * 0.003),

                    Text(
                      description,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: maxLines,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: size.height * 0.006),

                    Text(
                      price,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      oldPrice,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade600,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.red,
                        decorationThickness: 1.5,
                      ),
                    ),

                    const Spacer(),

                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: CustomButton(
                          textStyle: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                          height: size.height * 0.039,
                          backgroundColor: const Color(0xff515457),
                          text: 'أضف إلى العربة',
                          onPressed: () {},
                          icon: Image.asset(
                            'assets/icons/cart_button.png',
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
