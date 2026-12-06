import 'package:aurakart/features/chatbot/controller/chat_controller.dart';
import 'package:aurakart/features/chatbot/screen/widgets/chat_bubble.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final ChatController controller = Get.isRegistered<ChatController>()
      ? Get.find<ChatController>()
      : Get.put(ChatController(), permanent: true);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.scrollController.hasClients) {
        controller.scrollController.jumpTo(
          controller.scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final darkMode = Theme.of(context).brightness == Brightness.dark;
    final bg = darkMode ? AColors.dark : AColors.white;
    final surface = darkMode ? AColors.darkContainer : AColors.lightContainer;
    final border = darkMode ? AColors.borderDark : AColors.borderPrimary;
    final accent = darkMode ? AColors.primaryDark : AColors.primary;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Iconsax.arrow_left,
            color: darkMode ? AColors.textWhite : AColors.textPrimary,
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              'Dekozy Assistant',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Iconsax.trash,
              size: 20,
              color: darkMode ? AColors.textMutedDark : AColors.textSecondary,
            ),
            onPressed: () => controller.clearChat(),
            tooltip: 'Clear chat',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: border),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => ListView.builder(
                controller: controller.scrollController,
                padding: const EdgeInsets.all(ASizes.defaultSpace),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return ChatBubble(
                    isPrompt: message.isPrompt,
                    message: message.message,
                    time: DateFormat('hh:mm a').format(message.time),
                    products: message.products,
                  );
                },
              ),
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(
                      ASizes.defaultSpace,
                      0,
                      ASizes.defaultSpace,
                      10,
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: accent,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Typing…',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              ASizes.defaultSpace,
              10,
              ASizes.defaultSpace,
              MediaQuery.of(context).padding.bottom + 12,
            ),
            decoration: BoxDecoration(
              color: bg,
              border: Border(top: BorderSide(color: border)),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.promptController,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: const InputDecoration(
                        hintText: 'Ask about products, rooms, orders...',
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                      onSubmitted: (_) => controller.sendMessage(),
                    ),
                  ),
                  Obx(() {
                    if (controller.isLoading.value) {
                      return GestureDetector(
                        onTap: () => controller.stopGenerating(),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: AColors.error,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.stop_rounded,
                            color: AColors.white,
                            size: 20,
                          ),
                        ),
                      );
                    }
                    return ValueListenableBuilder<TextEditingValue>(
                      valueListenable: controller.promptController,
                      builder: (context, value, child) {
                        final hasText = value.text.trim().isNotEmpty;
                        return GestureDetector(
                          onTap: hasText ? () => controller.sendMessage() : null,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: hasText ? accent : border,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Iconsax.send_1,
                              color: hasText
                                  ? AColors.white
                                  : (darkMode
                                      ? AColors.textMutedDark
                                      : AColors.textSecondary),
                              size: 18,
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
