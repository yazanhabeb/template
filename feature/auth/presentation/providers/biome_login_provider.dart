import 'dart:convert';

import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_register_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_login_options_model.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/auth/domain/usecases/biometric_register_case.dart';
import 'package:app_name/feature/auth/domain/usecases/biometric_login_case.dart';
import 'package:app_name/feature/auth/domain/usecases/biometric_verify_case.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/utils/biometric_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passkeys/authenticator.dart';
import 'package:passkeys/types.dart';

final biometricLoginProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<AuthResponseModel>>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return _Notifier(
    DataStateModel.setDefultValue(defultValue: AuthResponseModel()),
    biometricRegisterOptionsUseCase:
        BiometricRegisterOptionsUseCase(authRepository: authRepository),
    biometricRegisterVerifyUseCase:
        BiometricRegisterVerifyUseCase(authRepository: authRepository),
    biometricLoginOptionsUseCase:
        BiometricLoginOptionsUseCase(authRepository: authRepository),
    biometricLoginVerifyUseCase:
        BiometricLoginVerifyUseCase(authRepository: authRepository),
  );
});

class _Notifier extends StateNotifier<DataStateModel<AuthResponseModel>> {
  final BiometricRegisterOptionsUseCase biometricRegisterOptionsUseCase;
  final BiometricRegisterVerifyUseCase biometricRegisterVerifyUseCase;
  final BiometricLoginOptionsUseCase biometricLoginOptionsUseCase;
  final BiometricLoginVerifyUseCase biometricLoginVerifyUseCase;

  _Notifier(
    super.state, {
    required this.biometricRegisterOptionsUseCase,
    required this.biometricRegisterVerifyUseCase,
    required this.biometricLoginOptionsUseCase,
    required this.biometricLoginVerifyUseCase,
  });

// --- دوال مساعدة للتحويل (Handling Padding & Base64URL) ---

  // 🛠️ الدالة الأهم: معالجة النص القادم من السيرفر ليقبله Flutter
  String _decodeBase64Url(String input) {
    return input;
  }

  Uint8List b64urlDecode(String input) {
    var normalized = input.replaceAll('-', '+').replaceAll('_', '/');
    while (normalized.length % 4 != 0) {
      normalized += '=';
    }
    return base64Decode(normalized);
  }

  String b64urlEncode(Uint8List bytes) {
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  Future<void> biometricRegister(
    WidgetRef ref, {
    required RegistrationOptions serverOptions,
  }) async {
    try {
      state = state.setLoading();

      final deviceId = await BiometricHelper.getDeviceFingerprint();

      final passkeyAuthenticator = PasskeyAuthenticator();

      var param = RegisterRequestType(
        challenge: _decodeBase64Url(serverOptions.challenge!),
        relyingParty: RelyingPartyType(
          id: serverOptions.rp!.id!,
          name: serverOptions.rp!.name!,
        ),
        user: UserType(
          id: serverOptions.user!.id!,
          name: serverOptions.user!.name!,
          displayName: serverOptions.user!.displayName!,
        ),
        /*  pubKeyCredParams:
            serverOptions!.pubKeyCredParams!.map<PubKeyCredParamType>((item) {
          if (kDebugMode) {
            print(
                'PubKeyCredParam - type: ${item["type"]}, alg: ${item["alg"]}');
          }
          return PubKeyCredParamType(
            type: item["type"],
            alg: item["alg"],
          );
        }).toList(),*/
        pubKeyCredParams: [
          // 1. ES256 (الخيار المفضل والموافق لمعايير أندرويد و iOS)
          PubKeyCredParamType(
            type: 'public-key',
            alg: -7,
          ),
          // 2. Ed25519 (خيار إضافي للأمان العالي)
          PubKeyCredParamType(
            type: 'public-key',
            alg: -8,
          ),
          // 3. RS256 (كخيار أخير للتوافقية)
          PubKeyCredParamType(
            type: 'public-key',
            alg: -257,
          ),
        ],
        timeout: serverOptions.timeout ?? 60000,
        attestation: "none",
        excludeCredentials: [],
        authSelectionType: AuthenticatorSelectionType(
          authenticatorAttachment: "platform",
          residentKey: 'preferred',
          requireResidentKey: false,
          // residentKey: 'required',
          //  requireResidentKey: true,
          userVerification: 'required',
        ),
      );

      final platformRes = await passkeyAuthenticator.register(param);

      final verifyPayload = platformRes.toJson();

      verifyPayload["deviceId"] = deviceId;
      verifyPayload["userId"] = serverOptions.user!.id!;

      //ref.read(tEDCProvider(Strings.loginfieldinputemail)).text =
      //  jsonEncode(verifyPayload);
      //  await Future.delayed(Duration(minutes: 1));

      final verifyResult = await biometricRegisterVerifyUseCase(verifyPayload);
      String? errorMsg;
      AuthResponseModel? verifyResponse;
      verifyResult.fold(
        (failure) {
          errorMsg = failure.message;
        },
        (success) {
          verifyResponse = success.data;
        },
      );

      if (errorMsg != null || verifyResponse == null) {
        state = state.setFaild(
          errorMessage:
              '2  ' + (errorMsg ?? 'Registration verification failed.'),
        );
        return;
      }

      if (verifyResponse?.success == true) {
        await _saveAuthData(verifyResponse);
        state = state.setSuccess(data: verifyResponse);
      } else {
        state = state.setFaild(
          errorMessage: '3  ' +
              (verifyResponse?.message ?? 'Registration verification failed.'),
        );
      }
    } catch (error) {
      state = state.setFaild(
        errorMessage: error.toString(),
      );
    }
  }

  Uint8List base64UrlToUint8List(String input) {
    var normalized = input.replaceAll('-', '+').replaceAll('_', '/');
    while (normalized.length % 4 != 0) {
      normalized += '=';
    }
    return Uint8List.fromList(base64.decode(normalized));
  }

  Future<void> biometricLogin(WidgetRef ref,
      {String? identifier, VoidCallback? onSuccess}) async {
    try {
      state = state.setLoading();

      final deviceId = await BiometricHelper.getDeviceFingerprint();

      final optionsPayload = {
        'deviceId': deviceId,
        if (identifier != null) 'identifier': identifier,
      };

      final optionsResult = await biometricLoginOptionsUseCase(optionsPayload);

      BiometricLoginOptionsResponse? serverOptions;
      String? errorMsg;

      optionsResult.fold(
        (failure) {
          errorMsg = failure.message;
        },
        (success) {
          serverOptions = success.data;
        },
      );

      if (errorMsg != null || serverOptions == null) {
        state = state.setFaild(
          errorMessage: errorMsg ?? 'Failed to get login options.',
        );
        return;
      }

      List<CredentialType>? allowCredentials = [];

      if (serverOptions?.allowCredentials != null) {
        allowCredentials.addAll(serverOptions?.allowCredentials!
                .map((c) => CredentialType(
                      id: c['id'],
                      type: c['type'],
                      transports: (c['transports'] as List?)?.cast<String>() ??
                          ['internal', 'hybrid'],
                    ))
                .toList() ??
            []);
      }

      final passkeyAuthenticator = PasskeyAuthenticator();
      // ref.read(tEDCProvider(Strings.loginfieldinputemail)).text =
      //   jsonEncode(serverOptions!.toJson());
      // await Future.delayed(Duration(minutes: 1));

      // call the platform authenticator to register a new passkey on the device
      final platformRes =
          await passkeyAuthenticator.authenticate(AuthenticateRequestType(
              challenge: _decodeBase64Url(serverOptions!.challenge!),
              relyingPartyId: serverOptions!.rpId!,
              mediation: MediationType.Optional,
              timeout: serverOptions?.timeout ?? 60000,
              userVerification: 'required',
              //allowCredentials: allowCredentials,
              preferImmediatelyAvailableCredentials: false));

      final verifyPayload = platformRes.toJson();
      verifyPayload["deviceId"] = deviceId;

      final verifyResult = await biometricLoginVerifyUseCase(verifyPayload);

      AuthResponseModel? verifyResponse;
      verifyResult.fold(
        (failure) {
          errorMsg = failure.message;
          if (failure.message.contains('-409')) {
            state = state.setFaild(
              errorMessage:
                  'No biometric credential found. Please register first.',
            );
            return;
          }
        },
        (success) {
          verifyResponse = success.data;
        },
      );

      if (errorMsg != null && verifyResponse == null) {
        state = state.setFaild(
          errorMessage: errorMsg ?? 'Login verification failed.',
        );
        return;
      }

      if (verifyResponse?.success == true) {
        await _saveAuthData(verifyResponse);
        onSuccess?.call();
        state = state.setSuccess(
          data: verifyResponse,
        );
      } else {
        state = state.setFaild(
          errorMessage: verifyResponse?.message ?? 'Login verification failed.',
        );
      }
    } catch (error) {
      state = state.setFaild(
        errorMessage: error.toString(),
      );
    }
  }

  Future<void> _saveAuthData(AuthResponseModel? data) async {
    if (data == null) return;
    StorageOperationService.instance.doLogin(data);
  }
}
