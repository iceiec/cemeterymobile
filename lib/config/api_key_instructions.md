# AI Chat Configuration Guide

## Current Issue
The AI chat feature is not working because the Google Gemini API key needs to be configured properly.

## Quick Fix (For Administrators)

### Step 1: Get a Free API Key
1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy the generated API key

### Step 2: Update the Configuration
1. Open `lib/config/app_config.dart`
2. Find this line:
   ```dart
   static const String geminiApiKey = 'AIzaSyDFvRjtJeqy8B7p2ZVnNxaFx4_EqCEHL8M';
   ```
3. Replace the key with your new API key:
   ```dart
   static const String geminiApiKey = 'YOUR_NEW_API_KEY_HERE';
   ```

### Step 3: Test the App
1. Run the app: `flutter run -d edge`
2. Navigate to AI Chat Support
3. Try sending a message

## Security Notes
- Never commit API keys to version control
- Consider using environment variables in production
- The current key in the code appears to be revoked/invalid

## Troubleshooting
If you still get errors:
1. Check if the API key is valid
2. Verify you have quota remaining
3. Check the debug console for detailed error messages
4. Try creating a new API key

## Alternative Solution (Temporary)
If you can't configure the API key right now, the app provides helpful error messages explaining the issue to users, and all other features continue to work normally.
