// Stub for nextcloud package - NOT USED

class NextcloudClient {
  NextcloudClient(String baseUrl, {String? username, String? password});
}

class WebDavClient {
  Future<List<dynamic>> ls(String path) async => [];
}

class Response {
  final int statusCode;
  final String body;
  Response(this.statusCode, this.body);
}

/// Type definition for a function that generates a path from parameters
typedef PathFunction = String Function(Map<String, String> params);

/// Stub function to convert a route pattern into a PathFunction
/// This is a simplified version of go_router's pathToFunction
PathFunction pathToFunction(String pattern) {
  return (Map<String, String> params) {
    String result = pattern;
    
    // Replace path parameters like :subpage with actual values
    params.forEach((key, value) {
      result = result.replaceAll(':$key', value);
    });
    
    return result;
  };
}

/// Stub class for Nextcloud user details quota
class UserDetailsQuota {
  final int free;
  final int used;
  final int total;
  final double relative;
  final int quota;

  UserDetailsQuota({
    required this.free,
    required this.used,
    required this.total,
    required this.relative,
    required this.quota,
  });

  factory UserDetailsQuota.fromJson(Map<String, dynamic> json) {
    return UserDetailsQuota(
      free: json['free'] as int? ?? 0,
      used: json['used'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      relative: (json['relative'] as num?)?.toDouble() ?? 0.0,
      quota: json['quota'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'free': free,
      'used': used,
      'total': total,
      'relative': relative,
      'quota': quota,
    };
  }
}
