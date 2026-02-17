import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userStorageProvider = StateProvider.autoDispose<UserModel?>((ref) {
  return StorageOperationService.instance.getUserData();
});
