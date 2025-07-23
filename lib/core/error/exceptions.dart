
class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

class DatabaseException implements Exception {
  final String message;
  DatabaseException(this.message);
}

class RefreshTokenExpiredException implements Exception {
  final String message;
  RefreshTokenExpiredException(this.message);

  @override
  String toString() => message;
}