# AI Chat Support Setup Guide

## Overview
This AI chat support feature integrates Google's Gemini API with your Firebase data to provide intelligent assistance to users about their cemetery contracts, payments, deceased family members, and app functionality.

## Features
- **Smart Context Awareness**: AI reads user's Firebase data (contracts, transactions, deceased family members)
- **Real-time Chat**: Live conversation with AI assistant
- **Firebase Integration**: Stores chat history in Firestore
- **User-specific Responses**: AI provides personalized answers based on user's data
- **Modern UI**: Clean, intuitive chat interface

## Setup Instructions

### 1. Get Gemini API Key
1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Create a new API key
4. Copy the API key

### 2. Configure API Key
1. Open `lib/config/gemini_config.dart`
2. Replace `YOUR_GEMINI_API_KEY_HERE` with your actual API key:
```dart
static const String _apiKey = 'your_actual_api_key_here';
```

### 3. Firebase Collections
The AI chat system reads from these Firebase collections:
- `users` - User profile information
- `transactions` - Payment history
- `contract` - Cemetery contracts
- `registeredDeceasedUser` - Deceased family members
- `chat_messages` - Chat history (created automatically)

### 4. Firestore Security Rules
Add these rules to your `firestore.rules` file:

```javascript
// Allow users to read their own data
match /users/{userId} {
  allow read, write: if request.auth != null && request.auth.uid == userId;
}

match /transactions/{transactionId} {
  allow read: if request.auth != null && 
    resource.data.uID == request.auth.uid;
}

match /contract/{contractId} {
  allow read: if request.auth != null && 
    resource.data.leessee == request.auth.currentUser.displayName;
}

match /registeredDeceasedUser/{deceasedId} {
  allow read: if request.auth != null && 
    resource.data.userID == request.auth.uid;
}

// Chat messages
match /chat_messages/{messageId} {
  allow read, write: if request.auth != null && 
    resource.data.userId == request.auth.uid;
}
```

## Usage

### Accessing AI Chat
1. **From Dashboard**: Tap the "AI Support" button on the main dashboard
2. **Direct Navigation**: Use `context.pushNamed('AiChatWidget')` in your code

### Chat Features
- **Quick Actions**: Pre-defined buttons for common queries
- **Context-Aware Responses**: AI knows about your contracts, payments, and family
- **Chat History**: Previous conversations are saved and displayed
- **Clear History**: Option to clear chat history

### Example Queries
- "Show me my recent payments"
- "What contracts do I have?"
- "Tell me about my deceased family members"
- "How do I make a payment?"
- "What's my account balance?"

## Technical Details

### AI Service (`lib/services/ai_chat_service.dart`)
- Handles Gemini API integration
- Fetches user context from Firebase
- Generates contextual responses
- Manages chat history

### Chat Models (`lib/models/chat_message.dart`)
- Defines chat message structure
- Handles Firebase serialization
- Manages message state

### UI Components
- `AiChatWidget`: Landing page with quick actions
- `AiChatPage`: Full chat interface
- Modern Material Design with custom theming

### Dependencies
- `google_generative_ai: ^0.4.4` - Gemini API client
- `cloud_firestore: 5.6.9` - Firebase database
- `firebase_auth: 5.6.0` - User authentication

## Troubleshooting

### Common Issues
1. **API Key Error**: Make sure your Gemini API key is correctly set
2. **Firebase Permission Denied**: Check Firestore security rules
3. **No User Data**: Ensure user is logged in and has data in Firebase
4. **Chat Not Loading**: Check internet connection and Firebase configuration

### Debug Mode
Enable debug logging by adding this to your main.dart:
```dart
import 'package:flutter/foundation.dart';

void main() {
  if (kDebugMode) {
    print('AI Chat Debug Mode Enabled');
  }
  runApp(MyApp());
}
```

## Security Considerations
- API keys are stored in code (consider using environment variables for production)
- User data is only accessible to authenticated users
- Chat history is user-specific and private
- AI responses are generated in real-time (not stored in Firebase)

## Future Enhancements
- Voice input/output
- Multi-language support
- Advanced analytics
- Integration with more Firebase collections
- Offline chat capabilities
- AI-powered recommendations

## Support
For technical support or questions about the AI chat feature, please contact the development team or create an issue in the project repository.
