// Stub for receive_sharing_intent package

class ReceiveSharingIntent {
  static Stream<List<SharedMediaFile>> get getMediaStream => Stream.value([]);
  static Stream<String> get getTextStream => Stream.value('');
  static Future<List<SharedMediaFile>> getInitialMedia() async => [];
  static Future<String?> getInitialText() async => null;
  static void reset() {}
}

class SharedMediaFile {
  final String path;
  final String? mimeType;
  SharedMediaFile(this.path, this.mimeType);
}
