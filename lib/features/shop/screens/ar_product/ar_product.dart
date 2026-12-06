import 'package:aurakart/common/widgets/appbar/appbar.dart';
import 'package:aurakart/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:aurakart/common/widgets/texts/product_title_text.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ArProductScreen extends StatefulWidget {
  const ArProductScreen({super.key, required this.product});

  final ProductModel product;

  @override
  State<ArProductScreen> createState() => _ArProductScreenState();
}

class _ArProductScreenState extends State<ArProductScreen> {
  // Default: 3D View first; second tab enables real ARCore / Scene Viewer AR
  bool _arMode = false;

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final pillBg = darkMode ? AColors.darkContainer : AColors.white;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;

    return Scaffold(
      appBar: AAppBar(
        showBackArrow: true,
        title: AProductTitleText(title: widget.product.title),
        actions: [
          AFavouriteIcon(productId: widget.product.id),
        ],
      ),
      body: Stack(
        children: [
          ModelViewer(
            key: ValueKey('${widget.product.id}_$_arMode'),
            src: widget.product.armodel,
            alt: widget.product.title,
            ar: _arMode,
            arModes: const ['scene-viewer', 'webxr', 'quick-look'],
            autoPlay: true,
            cameraControls: true,
            arPlacement: ArPlacement.floor,
            autoRotate: true,
          ),

          if (_arMode)
            Positioned(
              top: 12,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: pillBg,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: border),
                  ),
                  child: Text(
                    'Tap the AR icon at bottom-right to launch camera AR',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ),
            ),

          /// First: 3D View | Second: AR Camera
          Positioned(
            bottom: 28,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  color: pillBg,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: border),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ModeButton(
                      label: '3D View',
                      icon: Iconsax.box,
                      selected: !_arMode,
                      accent: accent,
                      darkMode: darkMode,
                      onTap: () => setState(() => _arMode = false),
                    ),
                    _ModeButton(
                      label: 'AR Camera',
                      icon: Icons.view_in_ar_rounded,
                      selected: _arMode,
                      accent: accent,
                      darkMode: darkMode,
                      onTap: () => setState(() => _arMode = true),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.accent,
    required this.darkMode,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected, darkMode;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final muted = darkMode ? AColors.textMutedDark : AColors.textSecondary;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? accent : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 17, color: selected ? AColors.white : muted),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: selected ? AColors.white : muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
