sealed class Either<L, R> {
  const Either();
  T fold<T>(T Function(L l) leftFn, T Function(R r) rightFn) => switch (this) {
        Left<L, R>(:final value) => leftFn(value),
        Right<L, R>(:final value) => rightFn(value),
      };
}

class Left<L, R> extends Either<L, R> {
  final L value;
  const Left(this.value);
}

class Right<L, R> extends Either<L, R> {
  final R value;
  const Right(this.value);
}

