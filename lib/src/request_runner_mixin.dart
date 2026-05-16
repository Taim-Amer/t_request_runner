import 'package:get/get.dart';
import 'data_state.dart';
import 'request_status.dart';

mixin RequestRunner on GetxController {
  Future<T?> runRequest<T>({
    required Future<DataState<T>> future,
    required void Function(RequestStatus s) setStatus,
    required void Function(T data) onSuccess,
    void Function(DataFailed<T> err)? onError,
    bool callUpdate = true,
    bool optimistic = false,
    void Function()? onOptimistic,
    void Function()? onRevert,
    void Function()? onCommit,
  }) async {
    setStatus(RequestStatus.loading);
    if (callUpdate) update();

    if (optimistic) {
      onOptimistic?.call();
      if (callUpdate) update();
    }

    try {
      final result = await future;

      if (result is DataSuccess<T>) {
        final data = result.data;
        if (data == null) {
          if (optimistic) onRevert?.call();
          setStatus(RequestStatus.error);
          if (callUpdate) update();
          return null;
        }

        onSuccess(data);
        if (optimistic) onCommit?.call();
        setStatus(RequestStatus.success);
        if (callUpdate) update();
        return data;
      }

      if (result is DataFailed<T>) {
        if (optimistic) onRevert?.call();
        setStatus(RequestStatus.error);
        onError?.call(result);
        if (callUpdate) update();
        return null;
      }

      if (optimistic) onRevert?.call();
      setStatus(RequestStatus.error);
      if (callUpdate) update();
      return null;
    } catch (_) {
      if (optimistic) onRevert?.call();
      setStatus(RequestStatus.error);
      if (callUpdate) update();
      return null;
    }
  }
}