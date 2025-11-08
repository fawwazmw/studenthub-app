/// Stub for readable bytes utility (Nextcloud feature removed)

extension ReadableBytes on int {
  String get readableBytes {
    if (this < 1024) return '$this B';
    if (this < 1024 * 1024) return '${(this / 1024).toStringAsFixed(1)} KB';
    if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}

/// Convert bytes to human-readable string
/// This is a helper function for use in widgets
String readableBytes(int? bytes) {
  if (bytes == null) return 'N/A';
  return bytes.readableBytes;
}
