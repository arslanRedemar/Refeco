import '../repositories/consumption_log_repository.dart';

/// Produces a [Map<DateTime, double>] mapping each day in [year]/[month]
/// to the total calories consumed on that day.
///
/// Days with no consumption logs are omitted from the map (not mapped to 0).
/// Callers should treat a missing key as zero calories.
class GetConsumptionCalendarUseCase {
  final ConsumptionLogRepository _repository;

  GetConsumptionCalendarUseCase(this._repository);

  Future<Map<DateTime, double>> execute(int year, int month) async {
    final start = DateTime(year, month, 1);
    // Last day of the month: day 0 of the following month.
    final end = DateTime(year, month + 1, 0);

    final logs = await _repository.getByDateRange(start, end);

    final result = <DateTime, double>{};
    for (final log in logs) {
      final key = DateTime(log.date.year, log.date.month, log.date.day);
      result[key] = (result[key] ?? 0.0) + log.calories;
    }

    return result;
  }
}
