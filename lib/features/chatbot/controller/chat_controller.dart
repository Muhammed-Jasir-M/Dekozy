import 'package:aurakart/features/shop/controllers/product/product_controller.dart';
import 'package:aurakart/features/shop/models/product_model.dart';
import 'package:aurakart/utils/helpers/network_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/chat_model.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  final promptController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final RxList<ChatModel> messages = <ChatModel>[].obs;
  final RxBool isLoading = false.obs;

  int _activeRequestId = 0;
  ChatSession? _chatSession;
  String _currentModelName = 'gemini-3.5-flash';

  final String _systemInstruction = '''
You are Dekozy's shopping & interior design assistant.
Dekozy is a home decor and furniture store (lighting, ceramics, sofas, tables, textiles, decor).
Tone: warm, concise, direct, human. Never use markdown **asterisks**, bullet symbols, or AI buzzwords. Use plain short sentences.

Capabilities you can guide users on:
- Product recommendations by room, budget, color, or material using the live inventory below.
- 3D / AR Camera preview on any product page ("View in 3D" -> "AR Camera").
- Checkout with Stripe cards or Cash on Delivery, saved items (Wishlist), and live order tracking.

CRITICAL PRODUCT CARD RULE:
Whenever you mention, recommend, or answer about one or more specific products from the LIVE STORE INVENTORY below, include the exact tag [[PRODUCT:<id>]] on its own line at the end of your reply (maximum 3 tags per reply).
Never invent product IDs or prices that are not in the inventory. Only use IDs listed below.
If the user asks something off-topic, briefly steer back to Dekozy products or interior styling.
''';

  @override
  void onInit() {
    super.onInit();
    _initializeChatUI();

    ever(messages, (_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  void _initializeChatUI() {
    messages.clear();
    messages.add(
      ChatModel(
        isPrompt: false,
        message:
            'Hi! I\'m your Dekozy assistant. Ask me for room ideas, product details, or budget picks.',
        time: DateTime.now(),
      ),
    );
    _chatSession = null;
  }

  List<ProductModel> _allCatalogProducts() {
    if (!Get.isRegistered<ProductController>()) return [];
    return ProductController.instance.featuredProducts;
  }

  void _initSessionWithModel(String modelName, String apiKey) {
    try {
      final model = GenerativeModel(
        model: modelName,
        apiKey: apiKey,
      );

      final products = _allCatalogProducts();
      String liveProductsContext = '';
      if (products.isNotEmpty) {
        final buf = StringBuffer(
          '\n\n### LIVE STORE INVENTORY (USE EXACT ID IN [[PRODUCT:<id>]]):\n',
        );
        for (final p in products) {
          final price = ProductController.instance.getProductPrice(p);
          final stock = p.stock > 0 ? 'In Stock (${p.stock})' : 'Out of Stock';
          final desc = (p.description ?? '').replaceAll('\n', ' ').trim();
          final shortDesc = desc.length > 110 ? '${desc.substring(0, 110)}...' : desc;
          buf.writeln(
            '- ID: ${p.id} | Title: ${p.title} | Brand: ${p.brand?.name ?? 'Dekozy'} | Price: ₹$price | Status: $stock | Info: $shortDesc',
          );
        }
        liveProductsContext = buf.toString();
      }

      final completeSystemInstruction = _systemInstruction + liveProductsContext;

      _chatSession = model.startChat(history: [
        Content.text('System Context: $completeSystemInstruction'),
        Content.model([
          TextPart('Understood. I will answer concisely and attach [[PRODUCT:id]] tags from the live inventory when recommending products.')
        ]),
      ]);
      _currentModelName = modelName;
    } catch (e) {
      debugPrint('Error initializing session: $e');
    }
  }

  /// Extracts [[PRODUCT:<id>]] tags and returns (cleanText, matchedProducts).
  (String, List<ProductModel>) _parseProductsFromReply(String raw) {
    final regex = RegExp(r'\[\[PRODUCT:([^\]]+)\]\]');
    final catalog = _allCatalogProducts();
    final matched = <ProductModel>[];
    final seenIds = <String>{};

    for (final match in regex.allMatches(raw)) {
      final id = match.group(1)?.trim() ?? '';
      if (id.isEmpty || seenIds.contains(id)) continue;
      final found = catalog.firstWhereOrNull((p) => p.id == id);
      if (found != null) {
        matched.add(found);
        seenIds.add(id);
      }
    }

    final cleanText = raw
        .replaceAll(regex, '')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();

    return (cleanText, matched);
  }

  void stopGenerating() {
    if (!isLoading.value) return;
    _activeRequestId++;
    isLoading.value = false;
    messages.add(
      ChatModel(
        isPrompt: false,
        message: 'Stopped.',
        time: DateTime.now(),
      ),
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  Future<void> sendMessage() async {
    final message = promptController.text.trim();
    if (message.isEmpty || isLoading.value) return;

    final key1 = dotenv.env['GEMINI_API_KEY_1'] ?? '';
    final key2 = dotenv.env['GEMINI_API_KEY_2'] ?? '';

    if (key1.isEmpty && key2.isEmpty) {
      messages.add(
        ChatModel(
          isPrompt: false,
          message:
              'API keys are not configured yet. Add GEMINI_API_KEY_1 to .env.',
          time: DateTime.now(),
        ),
      );
      return;
    }

    final activeKey = key1.isNotEmpty ? key1 : key2;
    final requestId = ++_activeRequestId;

    messages.add(
      ChatModel(
        isPrompt: true,
        message: message,
        time: DateTime.now(),
      ),
    );

    promptController.clear();
    isLoading.value = true;

    try {
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        throw Exception('No internet connection.');
      }

      if (_chatSession == null) {
        _initSessionWithModel(_currentModelName, activeKey);
      }

      GenerateContentResponse? response;
      try {
        response = await _chatSession?.sendMessage(Content.text(message));
      } catch (e) {
        final errorString = e.toString().toLowerCase();
        if (errorString.contains('not found') ||
            errorString.contains('not supported') ||
            errorString.contains('503') ||
            errorString.contains('unavailable')) {
          _initSessionWithModel('gemini-3.5-flash-lite', activeKey);
          response = await _chatSession?.sendMessage(Content.text(message));
        } else if (errorString.contains('429') &&
            key2.isNotEmpty &&
            key1.isNotEmpty) {
          _initSessionWithModel(_currentModelName, key2);
          response = await _chatSession?.sendMessage(Content.text(message));
        } else {
          rethrow;
        }
      }

      // Ignore response if user tapped Stop while waiting
      if (requestId != _activeRequestId) return;

      final rawText = response?.text?.trim();
      if (rawText != null && rawText.isNotEmpty) {
        final (cleanText, matchedProducts) = _parseProductsFromReply(rawText);
        messages.add(
          ChatModel(
            isPrompt: false,
            message: cleanText.isEmpty ? 'Here is what I found:' : cleanText,
            time: DateTime.now(),
            products: matchedProducts,
          ),
        );
      }
    } catch (e) {
      if (requestId != _activeRequestId) return;
      messages.add(
        ChatModel(
          isPrompt: false,
          message: 'Sorry, I couldn\'t process that right now. ($e)',
          time: DateTime.now(),
        ),
      );
    } finally {
      if (requestId == _activeRequestId) {
        isLoading.value = false;
      }
    }
  }

  void clearChat() {
    _activeRequestId++;
    isLoading.value = false;
    _initializeChatUI();
  }
}
