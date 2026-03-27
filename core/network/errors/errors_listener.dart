import 'dart:async';
import 'package:app_name/core/network/typedef.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiErrorsProvider = StreamProvider<Failure>((ref) async* {
  yield* ErrorsListeners.instance.networkErrors.stream;
});

class ErrorsListeners {
  ErrorsListeners._();

  final StreamController<Failure> networkErrors =
      StreamController<Failure>.broadcast();

  static final ErrorsListeners _instance = ErrorsListeners._();

  static ErrorsListeners get instance => _instance;

  Failure addError(Failure error) {
    networkErrors.add(error);
    return error;
  }

  void dispose() {
    networkErrors.close();
  }
}