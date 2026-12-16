class ServerException implements Exception {
  final String message;

  const ServerException({
    this.message = 'Une erreur serveur est survenue.',
  });

  @override
  String toString() => message;
}

class CacheException implements Exception {
  final String message;

  const CacheException({
    this.message = 'Une erreur de stockage local est survenue.',
  });

  @override
  String toString() => message;
}