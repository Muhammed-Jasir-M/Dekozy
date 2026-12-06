import 'package:aurakart/features/shop/models/product_model.dart';

class ChatModel {
  final bool isPrompt;
  final String message;
  final DateTime time;
  final List<ProductModel> products;

  ChatModel({
    required this.isPrompt,
    required this.message,
    required this.time,
    this.products = const [],
  });
}
