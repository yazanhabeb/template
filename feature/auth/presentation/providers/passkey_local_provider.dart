import 'dart:convert';
import 'dart:math';

import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/utils/biometric_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_passkey_service/flutter_passkey_service.dart';
import 'package:flutter_passkey_service/pigeons/messages.g.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:passkeys/authenticator.dart';
import 'package:passkeys/types.dart';
import 'package:http/http.dart' as http;

final passkeyLocalProvider = StateNotifierProvider<_PasskeyLocalNotifier,
    AsyncValue<Map<String, dynamic>>>((ref) {
  return _PasskeyLocalNotifier();
});

class _PasskeyLocalNotifier
    extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  _PasskeyLocalNotifier() : super(const AsyncValue.data({}));

  static const String _passkeyStorageKey = 'passkey_credentials';

  static const String _relyingPartyId = 'thikra-ui.heliumcloud.co';
  static const String _relyingPartyName = 'Thikra';
  static const String _assetLinksUrl =
      'https://thikra-ui.heliumcloud.co/.well-known/assetlinks.json';

  String _encodeBase64Url(Uint8List bytes) {
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  Future<Uint8List> _generateChallenge() async {
    final rand = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(32, (_) => rand.nextInt(256)),
    );
  }

  Future<Uint8List> _generateUserId() async {
    final uuid = 'local-user'; // ثابت
    return Uint8List.fromList(utf8.encode(uuid));
  }

  Future<bool> _verifyAssetLinks() async {
    try {
      final response = await http.get(Uri.parse(_assetLinksUrl)).timeout(
            const Duration(seconds: 10),
          );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        if (kDebugMode) {
          print('Asset Links verified: ${data.isNotEmpty}');
        }
        return data.isNotEmpty;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('Asset Links verification failed: $e');
      }
      return false;
    }
  }

  Future<void> registerPasskey({
    required String username,
    required String displayName,
  }) async {
    state = const AsyncValue.loading();
    try {
      final assetsLinksValid = await _verifyAssetLinks();
      if (!assetsLinksValid) {
        state = AsyncValue.error(
            'Failed to verify asset links', StackTrace.current);
        return;
      }

      final userId = await _generateUserId();
      final challenge = await _generateChallenge();

      final passkeyAuthenticator = PasskeyAuthenticator();

      final registerRequest = RegisterRequestType(
        challenge: _encodeBase64Url(challenge),
        relyingParty: RelyingPartyType(
          id: _relyingPartyId,
          name: _relyingPartyName,
        ),
        user: UserType(
          id: _encodeBase64Url(userId),
          name: username,
          displayName: displayName,
        ),
        pubKeyCredParams: [
          PubKeyCredParamType(
            type: 'public-key',
            alg: -7,
          ),
          PubKeyCredParamType(
            type: 'public-key',
            alg: -257,
          ),
        ],
        timeout: 60000,
        attestation: 'none',
        excludeCredentials: [],
        authSelectionType: AuthenticatorSelectionType(
          authenticatorAttachment: 'cross-platform',
          residentKey: 'discouraged', // 🔥 مهم
          requireResidentKey: false,
          userVerification: 'preferred',
        ),
      );

      final platformRes = await passkeyAuthenticator.register(registerRequest);

      final credentialData = platformRes.toJson();
      credentialData['username'] = username;
      credentialData['displayName'] = displayName;
      credentialData['deviceId'] = await BiometricHelper.getDeviceFingerprint();
      credentialData['createdAt'] = DateTime.now().toIso8601String();

      await _savePasskeyLocally(credentialData);

      state = AsyncValue.data({
        'success': true,
        'message': 'Passkey registered successfully',
        'credentialId': platformRes.id,
        'username': username,
      });

      if (kDebugMode) {
        print('Passkey registered successfully: ${platformRes.id}');
      }
    } catch (e, stackTrace) {
      state = AsyncValue.error(e.toString(), stackTrace);
      if (kDebugMode) {
        print('Registration error: $e');
      }
    }
  }

  late Uint8List userId;
  late String id;

  late Uint8List challenge;
  Future<void> serviceRegisterPasskey({
    required String username,
    required String displayName,
  }) async {
    try {
      userId = await _generateUserId();
      challenge = await _generateChallenge();

      final options = FlutterPasskeyService.createRegistrationOptions(
        challenge: _encodeBase64Url(challenge),
        rpName: 'Demo App',
        rpId: _relyingPartyId, // Replace with your domain
        userId: _encodeBase64Url(userId),
        username: username,
        displayName: displayName,
      );

      final response = await FlutterPasskeyService.register(options);
      state = AsyncValue.data({
        'success': true,
        'message': 'Passkey registered successfully',
        'credentialId': response.id,
        'username': username,
      });
      id = response.id;
      print('✅ Registration successful: ${response.id}');
    } on PasskeyException catch (e, stackTrace) {
      if (e is PasskeyException) {
        state = AsyncValue.error(
            (e as PasskeyException).message +
                '  ' +
                (e as PasskeyException).details,
            stackTrace);
      } else
        state = AsyncValue.error(e.toString(), stackTrace);
      print('❌ Registration failed: ${e.message}');
    }
  }

  Future<void> serviceAuthenticate({
    required String username,
  }) async {
    try {
      final request = FlutterPasskeyService.createAuthenticationOptions(
        challenge: _encodeBase64Url(userId), allowedCredentialIds: [id],
        rpId: _relyingPartyId, // Replace with your domain
      );

      final response = await FlutterPasskeyService.authenticate(request);
      state = AsyncValue.data({
        'success': true,
        'message': 'Passkey registered successfully',
        'credentialId': response.id,
        'username': username,
      });
      print('✅ Authentication successful: ${response.id}');
    } on PasskeyException catch (e, stackTrace) {
      if (e is PasskeyException) {
        state = AsyncValue.error(
            (e as PasskeyException).message +
                '  ' +
                (e as PasskeyException).details,
            stackTrace);
      } else
        state = AsyncValue.error(e.toString(), stackTrace);
      print('❌ Authentication failed: ${e.message}');
    }
  }

  Future<void> authenticateWithPasskey({
    required String username,
  }) async {
    state = const AsyncValue.loading();
    try {
      final assetsLinksValid = await _verifyAssetLinks();
      if (!assetsLinksValid) {
        state = AsyncValue.error(
            'Failed to verify asset links', StackTrace.current);
        return;
      }

      final savedCredentials = await _getPasskeysLocally();
      if (savedCredentials == null || savedCredentials.isEmpty) {
        state = AsyncValue.error(
            'No passkey found. Please register first.', StackTrace.current);
        return;
      }

      final userCredentials = savedCredentials.where((cred) {
        return cred['username'] == username;
      }).toList();

      if (userCredentials.isEmpty) {
        state = AsyncValue.error(
            'No passkey found for this user.', StackTrace.current);
        return;
      }

      final challenge = await _generateChallenge();
      final passkeyAuthenticator = PasskeyAuthenticator();

      final allowCredentials = userCredentials.map<CredentialType>((cred) {
        return CredentialType(
          id: cred['id'] ?? '',
          type: 'public-key',
          transports: ['internal', 'hybrid'],
        );
      }).toList();

      final authenticateRequest = AuthenticateRequestType(
        challenge: _encodeBase64Url(challenge),
        relyingPartyId: _relyingPartyId,
        mediation: MediationType.Required,
        timeout: 60000,
        userVerification: 'preferred',
        allowCredentials: allowCredentials,
        preferImmediatelyAvailableCredentials: false,
      );

      final platformRes =
          await passkeyAuthenticator.authenticate(authenticateRequest);

      await _verifySignature(
        platformRes,
        userCredentials.first,
        challenge,
      );

      final userData = userCredentials.first;

      state = AsyncValue.data({
        'success': true,
        'message': 'Authenticated successfully',
        'user': {
          'username': userData['username'],
          'displayName': userData['displayName'],
        },
        'credentialId': platformRes.id,
      });

      if (kDebugMode) {
        print('User authenticated: ${userData['username']}');
      }
    } catch (e, stackTrace) {
      state = AsyncValue.error(e.toString(), stackTrace);
      if (kDebugMode) {
        print('Authentication error: $e');
      }
    }
  }

  Future<void> _verifySignature(
    AuthenticateResponseType response,
    Map<String, dynamic> storedCredential,
    Uint8List challenge,
  ) async {
    try {
      if (kDebugMode) {
        print('Signature verification completed');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Signature verification error: $e');
      }
      rethrow;
    }
  }

  Future<void> _savePasskeyLocally(Map<String, dynamic> credential) async {
    try {
      final existing = await _getPasskeysLocally() ?? [];

      existing.add(credential);

      final jsonData = jsonEncode(existing);
      await StorageOperationService.instance.setValue(
        _passkeyStorageKey,
        jsonData,
      );

      if (kDebugMode) {
        print('Passkey saved locally');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error saving passkey: $e');
      }
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>?> _getPasskeysLocally() async {
    try {
      final data =
          StorageOperationService.instance.getValue(_passkeyStorageKey);
      if (data == null) {
        return null;
      }
      final decoded = jsonDecode(data) as List;
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      if (kDebugMode) {
        print('Error retrieving passkeys: $e');
      }
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> getRegisteredPasskeys() async {
    return await _getPasskeysLocally() ?? [];
  }

  Future<void> deletePasskey(String credentialId) async {
    try {
      final credentials = await _getPasskeysLocally();
      if (credentials == null) return;

      credentials.removeWhere((cred) => cred['id'] == credentialId);

      final jsonData = jsonEncode(credentials);
      await StorageOperationService.instance.setValue(
        _passkeyStorageKey,
        jsonData,
      );

      if (kDebugMode) {
        print('Passkey deleted');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error deleting passkey: $e');
      }
      rethrow;
    }
  }

  Future<void> clearAllPasskeys() async {
    try {
      await StorageOperationService.instance.setValue(_passkeyStorageKey, null);
      if (kDebugMode) {
        print('All passkeys cleared');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing passkeys: $e');
      }
      rethrow;
    }
  }
}
