import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

class GoogleAuthClient extends http.BaseClient {
  GoogleAuthClient._(this._headers);

  final Map<String, String> _headers;
  final http.Client _inner = http.Client();

  static Future<GoogleAuthClient> forAccount(
    GoogleSignInAccount account,
  ) async {
    return GoogleAuthClient._(await account.authHeaders);
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers.addAll(_headers);
    return _inner.send(request);
  }

  @override
  void close() => _inner.close();
}
