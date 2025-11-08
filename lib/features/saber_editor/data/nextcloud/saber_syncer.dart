/// Stub/Mock for Saber Syncer (Nextcloud sync removed)
/// This is a placeholder to prevent compilation errors

import 'dart:async';

enum BestFile {
  local,
  remote,
}

class SaberSyncFile {
  final String path;
  
  SaberSyncFile(this.path);
  
  static Future<SaberSyncFile> relative(String path) async {
    return SaberSyncFile(path);
  }
  
  String get relativeLocalPath => path;
  
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SaberSyncFile && path == other.path;
  
  @override
  int get hashCode => path.hashCode;
}

class SaberSyncInterface {
  static Future<BestFile> getBestFile(
    SaberSyncFile syncFile, {
    BestFile Function()? onLocalFileNotFound,
    BestFile Function()? onEqualFiles,
  }) async {
    return BestFile.local;
  }
}

class Uploader {
  final StreamController<SaberSyncFile> _controller = StreamController.broadcast();
  
  Stream<SaberSyncFile> get transferStream => _controller.stream;
  
  int get numPending => 0;
  
  List<SaberSyncFile> get pending => [];
  
  Future<void> enqueue({required SaberSyncFile syncFile}) async {
    // Stub: do nothing
  }
  
  /// Enqueue a file using its relative path
  Future<void> enqueueRel(String relativeFilePath) async {
    final syncFile = await SaberSyncFile.relative(relativeFilePath);
    await enqueue(syncFile: syncFile);
  }
  
  void bringToFront(SaberSyncFile syncFile) {
    // Stub: do nothing
  }
}

class Downloader {
  final StreamController<SaberSyncFile> _transferController = StreamController.broadcast();
  final StreamController<void> _queueController = StreamController.broadcast();
  
  bool _isRefreshing = false;
  
  Stream<SaberSyncFile> get transferStream => _transferController.stream;
  
  /// Stream that emits when the queue changes
  Stream<void> get queueStream => _queueController.stream;
  
  /// Whether the downloader is currently refreshing
  bool get isRefreshing => _isRefreshing;
  
  int get numPending => 0;
  
  List<SaberSyncFile> get pending => [];
  
  Future<void> enqueue({required SaberSyncFile syncFile}) async {
    // Stub: do nothing
    _queueController.add(null);
  }
  
  void bringToFront(SaberSyncFile syncFile) {
    // Stub: do nothing
  }
  
  /// Refresh the list of files to download
  Future<void> refresh() async {
    _isRefreshing = true;
    _queueController.add(null);
    
    // Simulate refresh delay
    await Future.delayed(const Duration(milliseconds: 100));
    
    _isRefreshing = false;
    _queueController.add(null);
  }
  
  void dispose() {
    _transferController.close();
    _queueController.close();
  }
}

class SaberSyncer {
  static final SaberSyncer instance = SaberSyncer._();
  SaberSyncer._();

  // Mock properties
  bool get isSyncing => false;
  bool get isLoggedIn => false;
  
  final Downloader downloader = Downloader();
  final Uploader uploader = Uploader();
  
  // Mock methods (do nothing)
  Future<void> sync() async {}
  Future<void> login() async {}
  Future<void> logout() async {}
}

// Global syncer instance
final syncer = SaberSyncer.instance;

