import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:aurakart/utils/loaders/animation_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AFullScreenLoader {
  static void openLoadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Material(
          color: AHelperFunctions.isDarkMode(Get.context!)
              ? AColors.dark
              : AColors.white,
          child: SafeArea(
            child: Center(
              child: AAnimationLoaderWidget(text: text, animation: animation),
            ),
          ),
        ),
      ),
    );
  }

  static void stopLoading() {
    final overlayContext = Get.overlayContext;
    if (overlayContext == null) return;

    final navigator = Navigator.of(overlayContext);
    if (navigator.canPop()) {
      navigator.pop();
    }
  }
}
