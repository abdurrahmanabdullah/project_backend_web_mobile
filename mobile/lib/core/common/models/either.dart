import 'failure_model.dart';

/// Either a failure ([Left]) or a success ([Right]).
sealed class Either<L, R> {
  const Either();

  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight) =>
      switch (this) {
        Left<L, R>(:final value) => onLeft(value),
        Right<L, R>(:final value) => onRight(value),
      };
}

final class Left<L, R> extends Either<L, R> {
  final L value;

  const Left(this.value);
}

final class Right<L, R> extends Either<L, R> {
  final R value;

  const Right(this.value);
}

extension EitherFailureX<R> on Either<FailureModel, R> {
  /// The success value, or throws the [FailureModel].
  R getOrThrow() => fold((failure) => throw failure, (value) => value);
}

/// Runs [action], turning anything it throws into a [FailureModel].
Future<Either<FailureModel, T>> guard<T>(
  String code,
  Future<T> Function() action,
) async {
  try {
    return Right(await action());
  } catch (e) {
    return Left(FailureModel(code: code, message: e.toString()));
  }
}
