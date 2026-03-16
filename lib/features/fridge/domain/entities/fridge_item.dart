import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingredient.dart';

part 'fridge_item.freezed.dart';

@freezed
class FridgeItem with _$FridgeItem {
  const factory FridgeItem({
    required String id,
    required String ingredientId,
    required double quantity,
    required String unit,
    DateTime? expirationDate,
    @Default('refrigerator') String storageLocation,
    String? notes,
    required DateTime addedAt,
    required DateTime updatedAt,
    // 조인된 ingredient 정보
    Ingredient? ingredient,
  }) = _FridgeItem;

  const FridgeItem._();

  bool get isExpired {
    if (expirationDate == null) return false;
    return expirationDate!.isBefore(DateTime.now());
  }

  bool get isExpiringSoon {
    if (expirationDate == null) return false;
    final threeDaysLater = DateTime.now().add(const Duration(days: 3));
    return !isExpired && expirationDate!.isBefore(threeDaysLater);
  }

  String get storageLocationLabel {
    switch (storageLocation) {
      case 'refrigerator':
        return '냉장';
      case 'freezer':
        return '냉동';
      case 'room_temp':
        return '실온';
      default:
        return storageLocation;
    }
  }
}
