import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoggerObserver extends ProviderObserver {
  const LoggerObserver();

  @override
  void didUpdateProvider(ProviderBase provider, Object? previousValue, Object? newValue, ProviderContainer container) {
    // ignore: avoid_print
    print('[Provider Updated] ${provider.name ?? provider.runtimeType} => $newValue');
    super.didUpdateProvider(provider, previousValue, newValue, container);
  }

  @override
  void didDisposeProvider(ProviderBase provider, ProviderContainer container) {
    // ignore: avoid_print
    print('[Provider Disposed] ${provider.name ?? provider.runtimeType}');
    super.didDisposeProvider(provider, container);
  }
}

