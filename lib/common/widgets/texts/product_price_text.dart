import 'package:flutter/material.dart';

class AProductPriceText extends StatelessWidget {
  const AProductPriceText({
    super.key,
    this.currencySign = '₹',
    required this.price,
    this.maxlines = 1,
    this.isLarge = false,
    this.lineThrough = false,
  });

  final String currencySign, price;
  final int maxlines;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {
    final baseStyle = isLarge
        ? Theme.of(context).textTheme.headlineMedium!
        : Theme.of(context).textTheme.titleLarge!;

    return Text(
      currencySign + price,
      maxLines: maxlines,
      overflow: TextOverflow.ellipsis,
      style: baseStyle.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
        decoration: lineThrough ? TextDecoration.lineThrough : null,
      ),
    );
  }
}
