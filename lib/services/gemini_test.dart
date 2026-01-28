import 'package:flutter/foundation.dart';
import 'gemini_ai_service.dart';

/// Test class to verify Gemini AI integration
class GeminiTest {
  static Future<void> runTest() async {
    if (!kDebugMode) return; // Only run in debug mode
    
    try {
      print('🧪 Starting Gemini AI Test...');
      
      final geminiService = GeminiAIService();
      
      // Test initialization
      print('📡 Initializing Gemini AI Service...');
      await geminiService.initialize();
      print('✅ Gemini AI Service initialized successfully');
      
      // Test basic message
      print('💬 Testing basic message...');
      final response1 = await geminiService.sendMessage('Hello, can you help me with cemetery services?');
      print('🤖 AI Response: $response1');
      
      // Test quick response
      print('⚡ Testing quick response...');
      final response2 = await geminiService.getQuickResponse('how to pay');
      print('🚀 Quick Response: $response2');
      
      // Test chat history
      print('📚 Testing chat history...');
      final history = geminiService.getChatHistory();
      print('📖 Chat history length: ${history.length}');
      
      print('🎉 All Gemini AI tests passed successfully!');
      
    } catch (e) {
      print('❌ Gemini AI test failed: $e');
    }
  }
}
