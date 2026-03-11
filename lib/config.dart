enum AppEnvironment { dev, prod }

class ApiConfig {
  // Change this to AppEnvironment.prod when you go live
  static const AppEnvironment env = AppEnvironment.dev;

  static String get baseUrl {
    switch (env) {
      case AppEnvironment.dev:
        return 'http://145.223.19.16';
      case AppEnvironment.prod:
        // Replace with your production URL when ready
        return 'https://your-production-domain.com';
    }
  }
}

class ApiEndpoints {
  static String get register => '${ApiConfig.baseUrl}/api/auth/register/';
  static String get submitKyc =>
      '${ApiConfig.baseUrl}/api/auth/service-provider/submit-kyc/';
  static String get categories => '${ApiConfig.baseUrl}/api/auth/categories/';
}
