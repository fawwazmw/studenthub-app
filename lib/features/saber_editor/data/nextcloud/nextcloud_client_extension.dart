/// Stub for Nextcloud client extensions (removed feature)

class NextcloudClientExtension {
  // Empty stub
  
  /// Create a NextcloudClientExtension with saved login details
  /// Returns null if user is not logged in
  static NextcloudClientExtension? withSavedDetails() {
    // Stub: Always return null since Nextcloud is not available
    return null;
  }
  
  // Stub API properties
  final _ProvisioningApi provisioningApi = _ProvisioningApi();
}

class _ProvisioningApi {
  final _Users users = _Users();
}

class _Users {
  Future<_UserResponse> getCurrentUser() async {
    // Stub: Return empty user data
    return _UserResponse();
  }
}

class _UserResponse {
  final _Ocs ocs = _Ocs();
  final _ResponseBody body = _ResponseBody();
}

class _ResponseBody {
  final _Ocs ocs = _Ocs();
}

class _Ocs {
  final _OcsData data = _OcsData();
}

class _OcsData {
  final dynamic quota = null;
}
