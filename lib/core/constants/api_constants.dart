class ApiConstants {
  static const String defaultBaseUrl = 'https://mock-api.calleyacd.com/api';

  static String get baseUrl {
    return const String.fromEnvironment('BASE_URL', defaultValue: defaultBaseUrl);
  }

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String getLists = '/list';
  static const String getListDetails = '/list/';
}
