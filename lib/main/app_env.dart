enum AppEnvironment { dev, staging, prod }

class EnvInfo {
  final AppEnvironment env;
  const EnvInfo(this.env);

  String get appName => switch (env) {
        AppEnvironment.dev => 'StudentHub (Dev)',
        AppEnvironment.staging => 'StudentHub (Staging)',
        AppEnvironment.prod => 'StudentHub',
      };

  String get envName => switch (env) {
        AppEnvironment.dev => 'DEV',
        AppEnvironment.staging => 'STAGING',
        AppEnvironment.prod => 'PROD',
      };

  String get connectionString => switch (env) {
        // DEVELOPMENT CONFIGURATION:
        // 
        // UNTUK PHYSICAL DEVICE - Gunakan Cloudflare Tunnel
        // URL: https://studenthub-api.fwzdev.site
        // Bisa diakses dari mana saja (WiFi, mobile data, etc)
        // No WiFi/ADB setup needed!
        AppEnvironment.dev => 'https://studenthub-api.fwzdev.site/api',
        
        // STAGING - Cloudflare Tunnel (Production-like testing)
        AppEnvironment.staging => 'https://studenthub-api.fwzdev.site/api',
        
        // PRODUCTION - Ganti dengan domain production nanti
        AppEnvironment.prod => 'https://api.studenthub.com/api',
      };

  String get webSocketUrl => switch (env) {
        AppEnvironment.dev => 'wss://dev.api.studenthub.local/ws',
        AppEnvironment.staging => 'wss://staging.api.studenthub.local/ws',
        AppEnvironment.prod => 'wss://api.studenthub.local/ws',
      };
}

