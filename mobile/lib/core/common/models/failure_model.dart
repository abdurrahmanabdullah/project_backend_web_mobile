/// Standard error returned (as the `Left` of an `Either`) by every repository.
class FailureModel implements Exception {
  final String code;
  final String message;

  const FailureModel({required this.code, required this.message});

  /// Only the message: controllers show `e.toString()` to the user.
  @override
  String toString() => message;
}
