import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

const _googleWebClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');

// El client ID Web llega por --dart-define-from-file=dart_defines.json (ver
// RELEASE.md). En web es el `clientId`; en Android debe ir como
// `serverClientId` (sin google-services.json Android ignora `clientId`) y el
// cliente OAuth Android se resuelve por paquete + SHA-1 de la firma.
final googleSignInInstance = GoogleSignIn(
  clientId: kIsWeb && _googleWebClientId.isNotEmpty ? _googleWebClientId : null,
  serverClientId: !kIsWeb && _googleWebClientId.isNotEmpty
      ? _googleWebClientId
      : null,
  scopes: ['https://www.googleapis.com/auth/drive.appdata'],
);

final googleAccountProvider =
    StateNotifierProvider<
      GoogleAccountNotifier,
      AsyncValue<GoogleSignInAccount?>
    >((ref) => GoogleAccountNotifier());

class GoogleAccountNotifier
    extends StateNotifier<AsyncValue<GoogleSignInAccount?>> {
  GoogleAccountNotifier() : super(const AsyncValue.loading()) {
    _trySilentSignIn();
  }

  String? _lastSignInError;
  String? get lastSignInError => _lastSignInError;

  Future<void> _trySilentSignIn() async {
    try {
      final account = await googleSignInInstance.signInSilently();
      if (mounted) state = AsyncValue.data(account);
    } catch (error) {
      debugPrint('Silent Google Sign-In failed (${error.runtimeType}).');
      if (mounted) state = const AsyncValue.data(null);
    }
  }

  Future<bool> signIn() async {
    _lastSignInError = null;
    try {
      final account = await googleSignInInstance.signIn();
      if (mounted) state = AsyncValue.data(account);
      if (account == null) {
        _lastSignInError = 'Se canceló el inicio de sesión con Google.';
        return false;
      }
      return true;
    } catch (error) {
      debugPrint(
        'Google Sign-In failed (${error is PlatformException ? error.code : error.runtimeType}).',
      );
      _lastSignInError = _friendlySignInError(error);
      if (mounted) state = const AsyncValue.data(null);
      return false;
    }
  }

  String _friendlySignInError(Object error) {
    final details = error.toString();
    if (details.contains('DEVELOPER_ERROR') ||
        RegExp(r'(?:ApiException:\s*)?10:').hasMatch(details)) {
      return 'Google rechazó esta instalación por su configuración OAuth. '
          'Verifica el paquete Android y la huella SHA-1 en Google Cloud.';
    }
    if (error is PlatformException && error.code == 'network_error') {
      return 'No se pudo conectar con Google. Revisa tu conexión a internet e inténtalo de nuevo.';
    }
    if (error is PlatformException && error.code == 'sign_in_failed') {
      return 'Google no pudo autenticar esta instalación (${error.code}). '
          'Verifica la configuración OAuth Android en Google Cloud.';
    }
    return 'No se pudo conectar con Google. Verifica tu cuenta y vuelve a intentarlo.';
  }

  Future<void> signOut() async {
    await googleSignInInstance.signOut();
    if (mounted) state = const AsyncValue.data(null);
  }
}
