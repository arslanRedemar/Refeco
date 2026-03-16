import '../entities/fridge_item.dart';
import '../repositories/fridge_repository.dart';

class GetExpiringItems {
  final FridgeRepository _repository;

  GetExpiringItems(this._repository);

  Future<List<FridgeItem>> execute({int withinDays = 3}) {
    return _repository.getExpiringItems(withinDays: withinDays);
  }
}
