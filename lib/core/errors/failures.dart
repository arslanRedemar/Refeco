sealed class Failure {
  final String message;
  const Failure(this.message);
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = '데이터베이스 오류가 발생했습니다.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = '데이터를 찾을 수 없습니다.']);
}

final class ValidationFailure extends Failure {
  const ValidationFailure([super.message = '입력값이 올바르지 않습니다.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = '알 수 없는 오류가 발생했습니다.']);
}
