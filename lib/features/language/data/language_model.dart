class AppLanguage {
  final String code;
  final String nativeName;
  final String caption;

  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.caption,
  });

  static const List<AppLanguage> supportedLanguages = [
    AppLanguage(code: 'en', nativeName: 'English', caption: 'Hi'),
    AppLanguage(code: 'hi', nativeName: 'हिंदी', caption: 'नमस्ते'),
    AppLanguage(code: 'bn', nativeName: 'বাংলা', caption: 'হ্যালো'),
    AppLanguage(code: 'kn', nativeName: 'ಕನ್ನಡ', caption: 'ನಮಸ್ಕಾರ'),
    AppLanguage(code: 'pa', nativeName: 'ਪੰਜਾਬੀ', caption: 'ਸਤਿ ਸ਼੍ਰੀ ਅਕਾਲ'),
    AppLanguage(code: 'ta', nativeName: 'தமிழ்', caption: 'வணக்கம்'),
    AppLanguage(code: 'te', nativeName: 'తెలుగు', caption: 'నమస్కారం'),
    AppLanguage(code: 'fr', nativeName: 'Français', caption: 'Bonjour'),
    AppLanguage(code: 'es', nativeName: 'Español', caption: 'Hola'),
  ];
}
