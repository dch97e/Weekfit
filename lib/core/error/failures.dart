sealed class Failure implements Exception {
  const Failure(this.message);
  final String message;

  @override
  String toString() => message;
}

class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class PlanFailure extends Failure {
  const PlanFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
