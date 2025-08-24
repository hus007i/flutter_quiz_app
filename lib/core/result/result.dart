import 'package:equatable/equatable.dart';

import '../errors/failures.dart';

abstract class Result<T> extends Equatable {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  T? get data => isSuccess ? (this as Success<T>).data : null;
  Failure? get failure => isFailure ? (this as Failure<T>).failure : null;

  @override
  List<Object?> get props => [];
}

class Success<T> extends Result<T> {
  const Success(this.data);

  @override
  final T data;

  @override
  List<Object?> get props => [data];
}

class Failure<T> extends Result<T> {
  const Failure(this.failure);

  @override
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
