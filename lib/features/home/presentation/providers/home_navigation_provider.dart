import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeNavigationNotifier extends StateNotifier<int> {
  HomeNavigationNotifier() : super(0);

  void setTab(int index) => state = index;
}

final homeNavigationProvider = StateNotifierProvider<HomeNavigationNotifier, int>((ref) {
  return HomeNavigationNotifier();
});
