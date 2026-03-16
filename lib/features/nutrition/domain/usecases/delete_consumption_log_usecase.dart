import '../repositories/consumption_log_repository.dart';

/// Deletes a [ConsumptionLog] by [id].
///
/// The repository implementation is responsible for also resetting the linked
/// meal plan entry's [isConsumed] flag if [ConsumptionLog.mealPlanEntryId]
/// is non-null.
class DeleteConsumptionLogUseCase {
  final ConsumptionLogRepository _repository;

  DeleteConsumptionLogUseCase(this._repository);

  Future<void> execute(String id) async {
    await _repository.delete(id);
  }
}
