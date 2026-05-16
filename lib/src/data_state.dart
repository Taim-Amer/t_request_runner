import 'package:dio/dio.dart';

sealed class DataState<T> {
  const DataState();
}

class DataSuccess<T> extends DataState<T> {
  final T data;
  const DataSuccess(this.data);
}

class DataFailed<T> extends DataState<T> {
  final Response? error;
  final String message;
  const DataFailed(this.error, {required this.message});
}