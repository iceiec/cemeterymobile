import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../config/app_config.dart';

class GeminiAIService {
  static final GeminiAIService _instance = GeminiAIService._internal();
  factory GeminiAIService() => _instance;
  GeminiAIService._internal();

  late GenerativeModel _model;
  late ChatSession _chatSession;
  bool _isInitialized = false;

  /// Initialize the Gemini AI service
  Future<void> initialize() async {
    try {
      // Always reinitialize to ensure we get the latest system prompt
      _isInitialized = false;

      // Validate API key first
      if (!AppConfig.isApiKeyConfigured) {
        throw Exception('Invalid or placeholder API key detected. Please configure a valid Gemini API key.');
      }

      if (kDebugMode) {
        print('Initializing GeminiAIService with API key: ${AppConfig.geminiApiKey.substring(0, 10)}...');
        print('Running on platform: ${kIsWeb ? 'Web' : 'Native'}');
        print('API Key length: ${AppConfig.geminiApiKey.length}');
        print('API Key configured: ${AppConfig.isApiKeyConfigured}');
        print('Using model: gemini-1.5-flash');
        print('API URL: ${AppConfig.geminiApiUrl}');
      }

      // Add a small delay for web platform to ensure network is ready
      if (kIsWeb) {
        await Future.delayed(Duration(milliseconds: 500));
      }

      // Test API key with a simple request first
      if (kDebugMode) {
        print('Testing API key with simple request...');
        try {
          final testModel = GenerativeModel(
            model: 'gemini-2.5-flash',
            apiKey: AppConfig.geminiApiKey,
          );
          final testResponse = await testModel.generateContent([Content.text('Hello')]);
          final responseText = testResponse.text ?? '';
          print('API key test successful: ${responseText.length > 50 ? responseText.substring(0, 50) + '...' : responseText}');
        } catch (e) {
          print('API key test failed: $e');
          throw Exception('API key validation failed: $e');
        }
      }

      // Configure the model
      _model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: AppConfig.geminiApiKey,
        generationConfig: GenerationConfig(
          temperature: AppConfig.temperature,
          topK: 40,
          topP: 0.95,
          maxOutputTokens: AppConfig.maxTokens,
        ),
        safetySettings: [
          SafetySetting(HarmCategory.harassment, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.medium),
        ],
      );

      // Start a new chat session
      _chatSession = _model.startChat(
        history: [
          Content.text(
            'You are a helpful AI assistant for the Tomb Mobile app, a cemetery management system. '
            'You help users with questions about cemetery services, contract management, payments, '
            'and general cemetery-related inquiries. Be professional, empathetic, and helpful. '
            'Always provide accurate information and guide users to the appropriate sections of the app '
            'when needed. '
            'CRITICAL PAYMENT AND RENEWAL INFORMATION: '
            'FOR PAYMENTS: Users CAN and SHOULD pay their outstanding balances directly through the app using the "Pay Contracts" section. This is the PRIMARY and PREFERRED payment method. Users can also pay at Baliwag Municipal Hall as an alternative option. '
            'FOR RENEWALS: Contract renewals must be done at Baliwag Municipal Hall, NOT through the app. '
            'RESPONSE RULES: '
            '1. When users ask about payments, ALWAYS say: "You can pay your balance through the Pay Contracts section in this app (recommended), or at Baliwag Municipal Hall." '
            '2. When users ask about renewals, say: "Contract renewals must be done at Baliwag Municipal Hall." '
            '3. NEVER say payments can only be done at Municipal Hall. '
            '4. ALWAYS mention the app payment option first for payments. '
            'IMPORTANT DOCUMENT IDENTIFICATION: '
            'When displaying deceased records or contract information, always refer to the document identifier as "Document ID" instead of "Contract ID". The document identifier represents the Firestore document ID, not the contract ID number. '
            'If you cannot answer a question, politely explain that you can only help '
            'with cemetery-related topics and suggest contacting the cemetery administration.',
          ),
        ],
      );

      _isInitialized = true;

      if (kDebugMode) {
        print('GeminiAIService initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing GeminiAIService: $e');
        print('Error type: ${e.runtimeType}');
        print('Full error details: ${e.toString()}');
        print('API Key being used: ${AppConfig.geminiApiKey.substring(0, 10)}...');
        print('Model being used: gemini-pro');
      }
      rethrow;
    }
  }

  /// Initialize with retry mechanism for network issues
  Future<void> _initializeWithRetry({int maxRetries = 3}) async {
    int attempts = 0;
    while (attempts < maxRetries) {
      try {
        await initialize();
        return; // Success, exit retry loop
      } catch (e) {
        attempts++;
        final errorString = e.toString().toLowerCase();
        
        if (errorString.contains('failed host lookup') || errorString.contains('socketexception')) {
          if (attempts < maxRetries) {
            if (kDebugMode) {
              print('Network error on attempt $attempts, retrying in ${attempts * 2} seconds...');
            }
            await Future.delayed(Duration(seconds: attempts * 2));
            continue;
          }
        }
        // If not a network error or max retries reached, rethrow
        rethrow;
      }
    }
  }

  /// Send a message to the AI and get a response
  Future<String> sendMessage(String message) async {
    try {
      if (!_isInitialized) {
        // Try to initialize with retry for network issues
        await _initializeWithRetry();
      }

      if (message.trim().isEmpty) {
        return 'Please enter a message.';
      }

      // Send the message to the AI
      final response = await _chatSession.sendMessage(
        Content.text(message),
      );

      if (response.text == null || response.text!.isEmpty) {
        return 'I apologize, but I couldn\'t generate a response. Please try again.';
      }

      return response.text!;
    } catch (e) {
      if (kDebugMode) {
        print('Error sending message to Gemini AI: $e');
        print('Error type: ${e.runtimeType}');
        print('Full error details: ${e.toString()}');
      }

      // Handle specific error types with more detailed messages
      final errorString = e.toString().toLowerCase();
      
      if (errorString.contains('failed host lookup') || errorString.contains('socketexception')) {
        return '🌐 **Network Connection Issue**\n\nUnable to connect to Google\'s AI service. This could be due to:\n\n• **Internet connectivity**: Check your internet connection\n• **Firewall/Proxy**: Your network may be blocking the connection\n• **DNS issues**: Try refreshing the page or restarting the app\n\n**For Web Users:**\n• Try refreshing the browser page\n• Check if other websites are loading properly\n• Try using a different network connection\n\n**Error Code:** NETWORK_CONNECTION_FAILED';
      } else if (errorString.contains('api_key_invalid') || errorString.contains('invalid api key')) {
        return '🔧 **AI Service Configuration Issue**\n\nThe AI service is currently unavailable due to an API key configuration problem. Please contact the administrator to resolve this issue.\n\n**Error Code:** API_KEY_INVALID';
      } else if (errorString.contains('quota_exceeded') || errorString.contains('quota exceeded')) {
        return '⚠️ **Service Temporarily Unavailable**\n\nThe AI service has reached its usage limit for today. Please try again later or contact support for assistance.\n\n**Error Code:** QUOTA_EXCEEDED';
      } else if (errorString.contains('safety') || errorString.contains('blocked')) {
        return '🛡️ **Message Blocked**\n\nYour message was blocked by safety filters. Please rephrase your question in a different way.\n\n**Error Code:** SAFETY_FILTER';
      } else if (errorString.contains('network') || errorString.contains('connection')) {
        return '🌐 **Connection Issue**\n\nThere seems to be a network connectivity problem. Please check your internet connection and try again.\n\n**Error Code:** NETWORK_ERROR';
      } else if (errorString.contains('timeout')) {
        return '⏱️ **Request Timeout**\n\nThe AI service is taking too long to respond. Please try again with a shorter message.\n\n**Error Code:** TIMEOUT';
      } else if (errorString.contains('503') || errorString.contains('server error')) {
        return '🔧 **Service Configuration Issue**\n\nThe AI service is returning a "Service Unavailable" error (503). This usually means:\n\n• **Invalid API Key**: The current API key may be revoked or invalid\n• **Service Temporarily Down**: Google\'s AI service may be experiencing issues\n• **Quota Exceeded**: Daily/monthly usage limits may be reached\n\n**For Administrators:**\n1. Get a new API key from: https://makersuite.google.com/app/apikey\n2. Update `lib/config/app_config.dart` with the new key\n3. Verify the key has sufficient quota\n\n**Error Code:** SERVICE_UNAVAILABLE_503';
      } else if (errorString.contains('401') || errorString.contains('unauthorized')) {
        return '🔑 **Authentication Error**\n\nThe AI service rejected the request due to authentication issues.\n\n**This usually means:**\n• Invalid or expired API key\n• API key doesn\'t have proper permissions\n\n**For Administrators:**\n1. Verify the API key in `lib/config/app_config.dart`\n2. Generate a new key at: https://makersuite.google.com/app/apikey\n3. Ensure the key has Gemini API access enabled\n\n**Error Code:** UNAUTHORIZED_401';
      } else if (errorString.contains('publisher model') || errorString.contains('generativelanguage-ga')) {
        return '🔧 **Model Configuration Error**\n\nThe AI service is having trouble accessing the Gemini model.\n\n**This usually means:**\n• API key doesn\'t have access to the Gemini API\n• Billing/quota issues with your Google Cloud project\n• Model not available in your region\n\n**For Administrators:**\n1. Check your Google Cloud Console billing\n2. Ensure Gemini API is enabled in your project\n3. Verify API key has proper permissions\n4. Try using a different model (gemini-pro vs gemini-1.5-flash)\n\n**Error Code:** PUBLISHER_MODEL_ERROR';
      } else {
        return '❌ **Unexpected Error**\n\nSorry, I encountered an unexpected error while processing your request. Please try again.\n\n**Error Details:** ${e.toString().length > 100 ? e.toString().substring(0, 100) + '...' : e.toString()}\n\n**Error Code:** UNKNOWN_ERROR';
      }
    }
  }

  /// Clear the chat history
  Future<void> clearChatHistory() async {
    try {
      if (!_isInitialized) {
        await initialize();
      }

      // Start a new chat session
      _chatSession = _model.startChat(
        history: [
          Content.text(
            'You are a helpful AI assistant for the Tomb Mobile app, a cemetery management system. '
            'You help users with questions about cemetery services, contract management, payments, '
            'and general cemetery-related inquiries. Be professional, empathetic, and helpful. '
            'Always provide accurate information and guide users to the appropriate sections of the app '
            'when needed. '
            'CRITICAL PAYMENT AND RENEWAL INFORMATION: '
            'FOR PAYMENTS: Users CAN and SHOULD pay their outstanding balances directly through the app using the "Pay Contracts" section. This is the PRIMARY and PREFERRED payment method. Users can also pay at Baliwag Municipal Hall as an alternative option. '
            'FOR RENEWALS: Contract renewals must be done at Baliwag Municipal Hall, NOT through the app. '
            'RESPONSE RULES: '
            '1. When users ask about payments, ALWAYS say: "You can pay your balance through the Pay Contracts section in this app (recommended), or at Baliwag Municipal Hall." '
            '2. When users ask about renewals, say: "Contract renewals must be done at Baliwag Municipal Hall." '
            '3. NEVER say payments can only be done at Municipal Hall. '
            '4. ALWAYS mention the app payment option first for payments. '
            'IMPORTANT DOCUMENT IDENTIFICATION: '
            'When displaying deceased records or contract information, always refer to the document identifier as "Document ID" instead of "Contract ID". The document identifier represents the Firestore document ID, not the contract ID number. '
            'If you cannot answer a question, politely explain that you can only help '
            'with cemetery-related topics and suggest contacting the cemetery administration.',
          ),
        ],
      );

      if (kDebugMode) {
        print('Chat history cleared with updated payment information');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing chat history: $e');
      }
    }
  }

  /// Get chat history
  List<Content> getChatHistory() {
    if (!_isInitialized) return [];
    return _chatSession.history.toList();
  }

  /// Check if the service is initialized
  bool get isInitialized => _isInitialized;

  /// Get a quick response for common questions
  Future<String> getQuickResponse(String question) async {
    try {
      if (!_isInitialized) {
        await initialize();
      }

      // Enhanced common questions and responses
      final commonQuestions = {
        'how to pay': 'You can pay your balance through the "Pay Contracts" section in this app (recommended), or at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan. Contact: 0447980391',
        'payment': 'You can pay your balance through the "Pay Contracts" section in this app (recommended), or at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan. Contact: 0447980391',
        'pay': 'You can pay your balance through the "Pay Contracts" section in this app (recommended), or at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan. Contact: 0447980391',
        'contract expiration': 'You can check your contract expiration dates in the "View Profile" section. The system will also send you notifications when your contract is due for renewal. ⚠️ If your contract has expired, the deceased will be moved directly to the vault.',
        'expired contract': '⚠️ If your contract has expired, the deceased will be moved directly to the vault. Please contact the municipal hall immediately at 0447980391 or visit 6 P. De Guzman St, Baliwag, 3006 Bulacan to resolve this matter.',
        'vault': 'When contracts expire, the deceased remains are moved to the vault as per municipal cemetery policy. Contact the municipal hall immediately at 0447980391 if your contract has expired.',
        'renew contract': 'Contract renewals must be done at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA). Contact: 0447980391',
        'renewal': 'Contract renewals must be done at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA). Contact: 0447980391',
        'register deceased': 'To register a deceased person, go to the "Register Deceased" section from the main dashboard. You\'ll need to provide the deceased person\'s information and select an available plot.',
        'transaction history': 'You can view your transaction history in the "Transaction History" section from the main dashboard.',
        'location': 'The cemetery is located at XV3R+XJM, Baliwag, Bulacan (https://maps.app.goo.gl/StQuQ4zeziKmziya8). Municipal Hall: 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA)',
        'address': 'The cemetery is located at XV3R+XJM, Baliwag, Bulacan (https://maps.app.goo.gl/StQuQ4zeziKmziya8). Municipal Hall: 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA)',
        'contact': 'You can contact us at 0447980391. Our location is at 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA) and visit our website at http://www.baliwag.gov.ph/',
        'phone': 'Contact number: 0447980391',
        'website': 'Our website is http://www.baliwag.gov.ph/',
        'balance': 'You can check your contract balance in the "View Profile" section. To pay your balance, use the "Pay Contracts" section in this app (recommended) or visit the municipal hall.',
        'contract status': 'You can check your contract status and details in the "View Profile" section from the main dashboard.',
        'help': 'I\'m here to help with cemetery-related questions. You can ask about payments, contracts, registrations, locations, or any other cemetery services. For urgent matters like expired contracts, contact 0447980391 immediately.',
        'hours': 'For operating hours and specific information, please contact us at 0447980391 or visit our website at http://www.baliwag.gov.ph/',
        'emergency': 'For urgent cemetery matters, contact us immediately at 0447980391 or visit 6 P. De Guzman St, Baliwag, 3006 Bulacan.',
      };

      final lowerQuestion = question.toLowerCase();
      for (final entry in commonQuestions.entries) {
        if (lowerQuestion.contains(entry.key)) {
          return entry.value;
        }
      }

      // If no quick response found, use the full AI
      return await sendMessage(question);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting quick response: $e');
      }
      return 'I apologize, but I couldn\'t process your request. Please try again.';
    }
  }
}
