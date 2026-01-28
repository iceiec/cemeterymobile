class GeminiConfig {
  // TODO: Replace with your actual Gemini API key
  // You can get your API key from: https://makersuite.google.com/app/apikey
  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';
  
  static const String modelName = 'gemini-1.5-flash';
  
  static String get apiKey {
    if (_apiKey == 'YOUR_GEMINI_API_KEY_HERE') {
      throw Exception('Please set your Gemini API key in lib/config/gemini_config.dart');
    }
    return _apiKey;
  }
  
  static bool get isConfigured => _apiKey != 'YOUR_GEMINI_API_KEY_HERE';
}