import 'package:aurakart/common/widgets/images/rounded_image.dart';
import 'package:aurakart/features/shop/models/order_model.dart';
import 'package:aurakart/features/shop/screens/order/order.dart';
import 'package:aurakart/navigation_menu.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/enums.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key, required this.order});

  final OrderModel order;

  String _headlineText() {
    if (order.items.isEmpty) {
      return 'Your order has been placed.';
    }
    final firstTitle = order.items.first.title;
    if (order.items.length == 1) {
      return 'Your order for $firstTitle has been placed.';
    }
    final extra = order.items.length - 1;
    return 'Your order for $firstTitle and $extra more ${extra == 1 ? 'item' : 'items'} has been placed.';
  }

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final surface = dark ? AColors.darkContainer : AColors.lightContainer;
    final cardBg = dark ? AColors.darkContainer : AColors.white;
    final border = dark ? AColors.borderDark : AColors.borderPrimary;
    final muted = dark ? AColors.darkGrey : AColors.textSecondary;

    final isShipped = order.status == OrderStatus.shipped ||
        order.status == OrderStatus.delivered;
    final isDelivered = order.status == OrderStatus.delivered;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            ASizes.defaultSpace,
            28,
            ASizes.defaultSpace,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Success Header
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Iconsax.tick_circle, size: 34, color: accent),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Order Placed',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _headlineText(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: muted),
                ),
              ),
              const SizedBox(height: 24),

              /// Ordered Items Card
              if (order.items.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Order ${order.id}',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '\u{20B9}${order.totalAmount.toStringAsFixed(0)}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: accent,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...order.items.take(3).map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              ARoundedImage(
                                imageUrl: item.image ?? '',
                                isNetworkImage:
                                    (item.image ?? '').startsWith('http'),
                                width: 52,
                                height: 52,
                                padding: const EdgeInsets.all(4),
                                backgroundColor: surface,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Qty ${item.quantity} · \u{20B9}${(item.price * item.quantity).toStringAsFixed(0)}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: muted),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),

              const SizedBox(height: 16),

              /// Dynamic Order Timeline
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Status',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 14),
                    _TimelineStep(
                      title: 'Ordered',
                      subtitle: order.formattedOrderDate,
                      isCompleted: true,
                      isLast: false,
                      accent: accent,
                      border: border,
                      muted: muted,
                    ),
                    _TimelineStep(
                      title: 'Shipped',
                      subtitle: isShipped
                          ? 'Your package is on the way'
                          : 'Preparing for dispatch',
                      isCompleted: isShipped,
                      isLast: false,
                      accent: accent,
                      border: border,
                      muted: muted,
                    ),
                    _TimelineStep(
                      title: 'Delivered',
                      subtitle: isDelivered
                          ? 'Delivered'
                          : 'Expected by ${order.formattedDeliveryDate}',
                      isCompleted: isDelivered,
                      isLast: true,
                      accent: accent,
                      border: border,
                      muted: muted,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// Actions
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.offAll(() => const NavigationMenu()),
                  child: const Text('Check Other Products'),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.off(() => const OrderScreen()),
                      child: const Text('My Orders'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          Get.offAll(() => const NavigationMenu()),
                      child: const Text('Go to Home'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.title,
    required this.subtitle,
    required this.isCompleted,
    required this.isLast,
    required this.accent,
    required this.border,
    required this.muted,
  });

  final String title;
  final String subtitle;
  final bool isCompleted;
  final bool isLast;
  final Color accent;
  final Color border;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? accent : Colors.transparent,
                border: Border.all(
                  color: isCompleted ? accent : border,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 11, color: Colors.white)
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: isCompleted ? accent : border,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: muted),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
