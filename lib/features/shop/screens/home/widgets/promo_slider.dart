import 'package:aurakart/common/widgets/images/rounded_image.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/image_strings.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class APromoSlider extends StatefulWidget {
  const APromoSlider({super.key});

  @override
  State<APromoSlider> createState() => _APromoSliderState();
}

class _APromoSliderState extends State<APromoSlider> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = dark ? AColors.primaryDark : AColors.primary;
    final inactive = dark ? AColors.borderDark : AColors.borderPrimary;
    const banners = AImages.promoBanners;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(ASizes.cardRadiusLg),
          child: CarouselSlider(
            options: CarouselOptions(
              height: 175,
              viewportFraction: 1,
              enableInfiniteScroll: true,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 550),
              autoPlayCurve: Curves.easeOutCubic,
              onPageChanged: (index, _) {
                setState(() => _currentIndex = index);
              },
            ),
            items: banners
                .map(
                  (assetPath) => ARoundedImage(
                    width: double.infinity,
                    fit: BoxFit.cover,
                    borderRadius: ASizes.cardRadiusLg,
                    imageUrl: assetPath,
                    isNetworkImage: false,
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < banners.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: _currentIndex == i ? 22 : 7,
                height: 5,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: _currentIndex == i ? accent : inactive,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
