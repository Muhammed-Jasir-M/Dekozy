import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/features/shop/screens/product_details/product_details.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChatBubble extends StatelessWidget {
  final bool isPrompt;
  final String message;
  final String time;
  final List<ProductModel> products;

  const ChatBubble({
    required this.isPrompt,
    required this.message,
    required this.time,
    this.products = const [],
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment:
            isPrompt ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isPrompt ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Flexible(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.8,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    color: isPrompt ? accent : surface,
                    border: isPrompt ? null : Border.all(color: border),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(14),
                      topRight: const Radius.circular(14),
                      bottomLeft: isPrompt
                          ? const Radius.circular(14)
                          : const Radius.circular(4),
                      bottomRight: isPrompt
                          ? const Radius.circular(4)
                          : const Radius.circular(14),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message,
                        style: TextStyle(
                          fontSize: 14,
                          color: isPrompt
                              ? AColors.white
                              : (darkMode
                                  ? AColors.textWhite
                                  : AColors.textPrimary),
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: isPrompt
                              ? AColors.white.withValues(alpha: 0.7)
                              : (darkMode
                                  ? AColors.textMutedDark
                                  : AColors.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (!isPrompt && products.isNotEmpty) ...[
            const SizedBox(height: 8),
            SizedBox(
              height: 92,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, index) => _ChatProductCard(
                  product: products[index],
                  darkMode: darkMode,
                  accent: accent,
                  border: border,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChatProductCard extends StatelessWidget {
  const _ChatProductCard({
    required this.product,
    required this.darkMode,
    required this.accent,
    required this.border,
  });

  final ProductModel product;
  final bool darkMode;
  final Color accent, border;

  @override
  Widget build(BuildContext context) {
    final price = ProductController.instance.getProductPrice(product);
    final cardBg = darkMode ? AColors.darkContainer : AColors.white;
    final imgBg = darkMode ? AColors.dark : AColors.lightContainer;

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: product)),
      child: Container(
        width: 244,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 72,
                height: 72,
                color: imgBg,
                padding: const EdgeInsets.all(4),
                child: CachedNetworkImage(
                  imageUrl: product.thumbnail,
                  fit: BoxFit.contain,
                  errorWidget: (_, __, ___) =>
                      const Icon(Iconsax.image, size: 22),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (product.brand != null)
                    Text(
                      product.brand!.name.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.7,
                        color: darkMode
                            ? AColors.textMutedDark
                            : AColors.textSecondary,
                      ),
                    ),
                  const SizedBox(height: 2),
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\u{20B9}$price',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: accent,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                            ),
                      ),
                      Icon(Iconsax.arrow_right_3, size: 14, color: accent),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
