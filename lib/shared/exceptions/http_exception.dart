import 'package:equatable/equatable.dart';

class AppException extends Equatable implements Exception {
  final String message;
  final int? code;
  final Object? cause;

  const AppException(this.message, {this.code, this.cause});

  @override
  List<Object?> get props => [message, code];
}

class HttpException extends AppException {
  const HttpException(String message, {int? code, Object? cause}) : super(message, code: code, cause: cause);
}

