import '../entities/fridge_item.dart';
import '../repositories/fridge_repository.dart';

class GetAllFridgeItems {
  final FridgeRepository _repository;

  GetAllFridgeItems(this._repository);

  Stream<List<FridgeItem>> execute() => _repository.watchAllItems();
}
