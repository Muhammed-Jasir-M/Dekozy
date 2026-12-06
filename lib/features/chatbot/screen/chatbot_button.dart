import 'package:aurakart/features/chatbot/screen/chatbot_screen.dart';
import 'package:aurakart/features/chatbot/controller/chatbot_button_controller.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/device/device_utility.dart';
import 'package:aurakart/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChatbotButton extends StatelessWidget {
  const ChatbotButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChatbotButtonController());
    final screenSize = AHelperFunctions.screenSize();
    final bottomNavHeight = ADeviceUtils.getBottomNavigationBarHeight();
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = dark ? AColors.primaryDark : AColors.buttonPrimary;

    return Obx(
      () {
        if (!controller.isButtonVisible.value) return const SizedBox.shrink();

        return Stack(
          children: [
            Positioned(
              left: controller.buttonPosition.value.dx,
              top: controller.buttonPosition.value.dy,
              child: Draggable(
                feedback: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: bg.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Iconsax.message_text_1,
                        color: AColors.white, size: 22),
                  ),
                ),
                childWhenDragging: const SizedBox.shrink(),
                child: GestureDetector(
                  onTap: () => Get.to(() => ChatbotScreen()),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: dark
                            ? AColors.borderDark
                            : AColors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: const Icon(Iconsax.message_text_1,
                        color: AColors.white, size: 22),
                  ),
                ),
                onDragEnd: (details) {
                  final newDx =
                      details.offset.dx.clamp(16, screenSize.width - 48 - 16);
                  final newDy = details.offset.dy
                      .clamp(16, screenSize.height - bottomNavHeight - 48 - 16);

                  controller.updatePosition(
                    Offset(newDx.toDouble(), newDy.toDouble()),
                    screenSize.width,
                    screenSize.height,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
