import 'package:freezed_annotation/freezed_annotation.dart';

part 'fridge_leftover.freezed.dart';

/// 냉장고 남은음식·반찬 도메인 엔티티.
///
/// [FridgeItem]과 달리 ingredientId 없이 자유 입력 [name]을 사용한다.
/// [linkedRecipeId]가 설정된 경우 해당 레시피의 영양 데이터를 사용하고,
/// 없으면 [manualCalories] 등 수동 입력 영양소를 사용한다.
@freezed
class FridgeLeftover with _$FridgeLeftover {
  const factory FridgeLeftover({
    required String id,
    required String name,
    required double quantity,
    required String unit,
    required DateTime addedAt,
    required DateTime updatedAt,
    DateTime? expirationDate,
    @Default('refrigerator') String storageLocation,
    String? notes,

    /// 레시피 연결 (optional). 설정 시 영양 계산에 해당 레시피 데이터 사용.
    String? linkedRecipeId,

    /// 수동 입력 영양소 (레시피 미연결 시)
    double? manualCalories,
    double? manualProtein,
    double? manualCarbohydrates,
    double? manualFat,
  }) = _FridgeLeftover;

  const FridgeLeftover._();

  /// 현재 유통기한이 지났는지 여부
  bool get isExpired {
    if (expirationDate == null) return false;
    return expirationDate!.isBefore(DateTime.now());
  }

  /// 유통기한이 3일 이내인지 여부 (만료 포함)
  bool get isExpiringSoon {
    if (expirationDate == null) return false;
    final threshold = DateTime.now().add(const Duration(days: 3));
    return expirationDate!.isBefore(threshold);
  }

  /// 보관 위치 한국어 라벨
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
