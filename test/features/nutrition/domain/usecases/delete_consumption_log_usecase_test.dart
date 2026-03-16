import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/delete_consumption_log_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late DeleteConsumptionLogUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = DeleteConsumptionLogUseCase(mockRepo);
  });

  group('DeleteConsumptionLogUseCase', () {
    test('repository.delete를 해당 id로 정확히 한 번 호출', () async {
      when(() => mockRepo.delete(any())).thenAnswer((_) async {});

      await useCase.execute('log-123');

      verify(() => mockRepo.delete('log-123')).called(1);
    });

    test('다른 id가 섞여있어도 지정된 id만 삭제', () async {
      when(() => mockRepo.delete(any())).thenAnswer((_) async {});

      await useCase.execute('log-abc');

      verify(() => mockRepo.delete('log-abc')).called(1);
      verifyNever(() => mockRepo.delete('log-xyz'));
    });

    test('repository가 예외를 던지면 그대로 전파', () async {
      when(() => mockRepo.delete(any())).thenThrow(Exception('DB 오류'));

      expect(() => useCase.execute('log-1'), throwsException);
    });
  });
}
