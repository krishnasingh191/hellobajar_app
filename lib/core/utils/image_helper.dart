class ImageHelper {
  static const String _baseUrl = 'https://hellobajar.com';

  static String getFullImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '$_baseUrl$path';
  }
}


