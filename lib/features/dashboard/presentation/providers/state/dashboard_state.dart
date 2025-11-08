class DashboardState {
  final bool isLoading;
  final Map<String, dynamic>? data;
  final String? error;

  const DashboardState({this.isLoading = false, this.data, this.error});

  factory DashboardState.initial() => const DashboardState();
  factory DashboardState.loading() => const DashboardState(isLoading: true);
  factory DashboardState.loaded(Map<String, dynamic> data) => DashboardState(data: data);
  factory DashboardState.error(String message) => DashboardState(error: message);
}

