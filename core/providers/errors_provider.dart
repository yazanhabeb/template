import 'package:app_name/core/network/typedef.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

final formErrorsProvider =
    StateNotifierProvider<FormErrorsNotifier, Map<String, String>>(
  (ref) => FormErrorsNotifier(),
);

class FormErrorsNotifier extends StateNotifier<Map<String, String>> {
  FormErrorsNotifier() : super({});

  void setErrors(Map<String, dynamic> errors) {
    state = errors.map((key, value) => MapEntry(key, value.toString()));
  }

  void setField(String key, String? value) {
    if (value == null) {
      state = {...state}..remove(key);
    } else {
      state = {...state, key: value};
    }
  }

  String? get(String key) => state[key];

  void clear() => state = {};
}

class FormErrorMapper {
  static void map(Ref ref, dynamic failure) {
    if (ref.mounted == false) {
      return;
    }
    final notifier = ref.read(formErrorsProvider.notifier);

    if (failure is Map<String, dynamic>) {
      notifier.setErrors(failure);
      return;
    }

    /// لو API يرجع داخل object
    if (failure is UnauthenticatedFailure) {
      notifier.setErrors(failure.errors);
      return;
    }

    if (failure is ServerFailure && failure.errors != null) {
      notifier.setErrors(failure.errors!);
      return;
    }

    /// fallback
    notifier.clear();
  }
}
