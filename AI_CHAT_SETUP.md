# AI Chat Support Setup Guide

This guide will help you set up the AI chat support feature for your cemetery navigation mobile app.

## 🚀 Features

The AI chat support system provides:

- **🗺️ Navigation Assistance**: Help users navigate cemetery sections and streets
- **📋 Firebase Data Queries**: Answer questions about deceased records, contracts, and transactions
- **🔍 App Feature Support**: Explain how to use various app features
- **💬 Real-time Chat**: Interactive chat interface with message bubbles
- **📊 Data Overview**: Quick access to app statistics and information

## 📋 Prerequisites

1. **Flutter SDK**: Version 3.0.0 or higher
2. **Firebase Project**: Your existing Firebase project with Firestore
3. **Gemini API Key**: Get your API key from [Google AI Studio](https://makersuite.google.com/app/apikey)

## 🔧 Setup Instructions

### 1. Get Your Gemini API Key

1. Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Create a new API key
4. Copy the API key for the next step

### 2. Configure the API Key

1. Open `lib/config/ai_config.dart`
2. Replace `YOUR_GEMINI_API_KEY_HERE` with your actual API key:

```dart
static const String geminiApiKey = 'your_actual_api_key_here';
```

### 3. Install Dependencies

The required dependency has already been added to `pubspec.yaml`:

```yaml
dependencies:
  google_generative_ai: ^0.4.0
```

Run the following command to install:

```bash
flutter pub get
```

### 4. Firebase Configuration

The AI chat system can read from the following Firebase collections:

- `users` - User accounts and profiles
- `contract` - Cemetery contracts
- `transactions` - Payment transactions
- `registeredDeceasedUser` - Deceased person records
- `registeredBeneficiaries` - Beneficiary information
- `images` - Cemetery images
- `audit` - System audit logs

Make sure your Firebase security rules allow read access to these collections.

## 🎯 Usage

### Accessing AI Chat

1. **From Dashboard**: Tap the floating chat button (💬) in the bottom-right corner
2. **From Navigation Hub**: Tap the floating chat button (💬) in the bottom-right corner
3. **Direct Navigation**: Use the route `/ai-chat-page` for the enhanced chat interface

### Chat Features

#### Basic Chat Tab
- Send messages to the AI assistant
- Get help with navigation, records, and app features
- View conversation history

#### Quick Help Tab
- Pre-defined questions for common topics
- Navigation help
- Records & contracts assistance
- Payment & renewal support
- General app support

#### Data Tab
- View Firebase data overview
- See app statistics
- Check navigation information

## 🔧 Customization

### Adding New Quick Help Topics

Edit `lib/ai_chat/ai_chat_page.dart` and modify the `_buildQuickHelpCard` method:

```dart
_buildQuickHelpCard(
  '🆕 New Topic',
  'Description of the new topic',
  [
    'Question 1?',
    'Question 2?',
    'Question 3?',
  ],
),
```

### Modifying AI Responses

Edit `lib/services/ai_chat_service.dart` and update the `_buildPrompt` method to customize how the AI responds to users.

### Adding New Firebase Collections

1. Update `AIConfig.accessibleCollections` in `lib/config/ai_config.dart`
2. Add new methods to `FirebaseDataService` in `lib/services/firebase_data_service.dart`
3. Update the AI prompt in `AIChatService._buildPrompt`

## 🛠️ Troubleshooting

### Common Issues

1. **API Key Error**: Make sure you've correctly set your Gemini API key in `ai_config.dart`
2. **Firebase Permission Denied**: Check your Firestore security rules
3. **No Response from AI**: Verify your internet connection and API key validity

### Debug Mode

Enable debug logging by adding this to your `main.dart`:

```dart
import 'package:flutter/foundation.dart';

void main() {
  if (kDebugMode) {
    print('AI Chat Debug Mode Enabled');
  }
  // ... rest of your main function
}
```

## 📱 Testing

### Test the AI Chat

1. Run the app: `flutter run -d edge` [[memory:7065793]]
2. Navigate to the dashboard or navigation hub
3. Tap the floating chat button
4. Try asking questions like:
   - "How do I navigate to section 15?"
   - "Show me my recent transactions"
   - "What streets are available?"
   - "How do I search for a deceased person?"

### Test Firebase Integration

1. Make sure you have some data in your Firebase collections
2. Ask the AI about specific records or data
3. Verify the AI can access and display the information correctly

## 🔒 Security Considerations

1. **API Key Security**: Never commit your API key to version control
2. **Firebase Rules**: Ensure proper security rules are in place
3. **Data Privacy**: The AI can access user data, so consider privacy implications
4. **Rate Limiting**: Monitor API usage to avoid exceeding limits

## 📈 Performance Optimization

1. **Caching**: Consider implementing response caching for common queries
2. **Lazy Loading**: Load Firebase data only when needed
3. **Message Limits**: The chat stores up to 50 messages by default
4. **Image Optimization**: Optimize any images used in the chat interface

## 🆘 Support

If you encounter any issues:

1. Check the Flutter console for error messages
2. Verify your API key and Firebase configuration
3. Test with simple questions first
4. Check your internet connection

## 🎉 Success!

Once configured, your AI chat support will provide:

- Intelligent assistance with cemetery navigation
- Real-time access to Firebase data
- User-friendly chat interface
- Comprehensive app support

The AI will be able to help users find deceased records, navigate cemetery sections, understand app features, and answer questions about contracts and payments.
