// Stub for workmanager package

class Workmanager {
  static Workmanager instance = Workmanager();
  
  Future<void> initialize(Function callbackDispatcher) async {}
  
  Future<void> registerPeriodicTask(
    String uniqueName,
    String taskName, {
    Duration? frequency,
    Map<String, dynamic>? inputData,
  }) async {}
  
  Future<void> cancelAll() async {}
}
