import 'package:flutter/foundation.dart';

import '../entities/fridge_item.dart';
import '../repositories/fridge_repository.dart';

class AddFridgeItem {
  final FridgeRepository _repository;

  AddFridgeItem(this._repository);

  Future<String> execute(FridgeItem item) async {
    debugPrint('[ReFeco][UseCase] AddFridgeItem: ingredientId=${item.ingredientId} qty=${item.quantity}${item.unit}');
    try {
      final id = await _repository.addItem(item);
      debugPrint('[ReFeco][UseCase] ✓ AddFridgeItem: result=$id');
      return id;
    } catch (e) {
      debugPrint('[ReFeco][UseCase] ✗ AddFridgeItem failed: $e');
      rethrow;
    }
  }
}
