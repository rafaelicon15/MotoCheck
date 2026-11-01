import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

const _googleWebClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');

// El client ID Web llega por --dart-define-from-file=dart_defines.json (ver
// RELEASE.md). En web es el `clientId`; en Android debe ir como
// `serverClientId` (sin google-services.json Android ignora `clientId`) y el
// cliente OAuth Android se resuelve por paquete + SHA-1 de la firma.
final googleSignInInstance = GoogleSignIn(
  clientId: kIsWeb && _googleWebClientId.isNotEmpty ? _googleWebClientId : null,
  serverClientId: !kIsWeb && _googleWebClientId.isNotEmpty ? _googleWebClientId : null,
  scopes: ['https://www.googleapis.com/auth/drive.appdata'],
);

final googleAccountProvider =
    StateNotifierProvider<GoogleAccountNotifier, AsyncValue<GoogleSignInAccount?>>(
        (ref) => GoogleAccountNotifier());

class GoogleAccountNotifier
    extends StateNotifier<AsyncValue<GoogleSignInAccount?>> {
  GoogleAccountNotifier() : super(const AsyncValue.loading()) {
    _trySilentSignIn();
  }

  Future<void> _trySilentSignIn() async {
    try {
      final account = await googleSignInInstance.signInSilently();
      if (mounted) state = AsyncValue.data(account);
    } catch (_) {
      if (mounted) state = const AsyncValue.data(null);
    }
  }

  Future<bool> signIn() async {
    try {
      final account = await googleSignInInstance.signIn();
      if (mounted) state = AsyncValue.data(account);
      return account != null;
    } catch (_) {
      if (mounted) state = const AsyncValue.data(null);
      return false;
    }
  }

  Future<void> signOut() async {
    await googleSignInInstance.signOut();
    if (mounted) state = const AsyncValue.data(null);
  }
}
