class TokenStorage {
  static String? _token;

  static void saveToken(String token) {
    _token = token;
  }

  static Future<String?> getToken() async {
    return _token;
  }

  static void clear() {
    _token = null;
  }
}
