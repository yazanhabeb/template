import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/network/errors/api_handler_mixin.dart';
 import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/datasources/remote_auth_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../presentation/providers/auth_providers.dart';

final authRepositoryProvider = Provider<AuthRepositoryImplement>((ref) {
  return AuthRepositoryImplement(ref,
      remoteAuthDataSource: ref.read(remoteAuthDataSourceProvider));
});

class AuthRepositoryImplement with ApiHandlerMixin {
  final RemoteAuthDataSource _remoteAuthDataSource;
  final Ref ref;
  AuthRepositoryImplement(this.ref,
      {required RemoteAuthDataSource remoteAuthDataSource})
      : _remoteAuthDataSource = remoteAuthDataSource;

  DataResponse<AuthResponseModel> login(GeneralRequestModel? data) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.login(data);
      result.fold(
        (l) {
          //  ref.read(authHandlerProvider).onLogout();
        },
        (r) {
          ref.read(authTokenProvider).saveTokens('test', 'test');
        },
      );
      return result;
    });
  }

//===============
}
