# Admin Notification System Setup Guide

This guide will help you set up the admin notification system for the cemetery management app.

## Features Added

1. **Admin Notification Button**: Only visible to users with `type: 'admin'` in their user document
2. **Notification Dialog**: Allows admins to send notifications to all users or specific users
3. **Firebase Cloud Functions**: Backend functions to handle notification sending
4. **Local Notifications**: Handles notifications when app is in foreground
5. **Push Notifications**: Handles notifications when app is in background

## Setup Instructions

### 1. Install Dependencies

The following dependencies have been added to `pubspec.yaml`:
- `firebase_messaging: 15.1.3`
- `flutter_local_notifications: 18.0.1`

Run the following command to install the new dependencies:
```bash
flutter pub get
```

### 2. Firebase Cloud Functions Setup

The Cloud Functions are already created in `firebase/functions/index.js`. To deploy them:

```bash
cd firebase/functions
npm install
firebase deploy --only functions
```

### 3. Android Configuration

Add the following to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.WAKE_LOCK" />
<uses-permission android:name="android.permission.VIBRATE" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />

<application>
    <!-- Firebase Messaging Service -->
    <service
        android:name="io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingService"
        android:exported="false">
        <intent-filter>
            <action android:name="com.google.firebase.MESSAGING_EVENT" />
        </intent-filter>
    </service>
</application>
```

### 4. iOS Configuration

Add the following to `ios/Runner/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
    <string>fetch</string>
    <string>remote-notification</string>
</array>
```

### 5. User Document Structure

Make sure your user documents in Firestore have the following structure:

```javascript
{
  "email": "user@example.com",
  "fullname": "John Doe",
  "displayName": "John Doe",
  "type": "admin", // or "user"
  "fcmToken": "fcm_token_here", // Will be automatically added
  "lastTokenUpdate": "timestamp"
}
```

### 6. Admin Access

To make a user an admin, update their document in Firestore:

```javascript
// In Firestore console or through code
db.collection('users').doc('USER_ID').update({
  type: 'admin'
});
```

## How It Works

### For Admins:
1. Admin users will see a notification button (campaign icon) in the dashboard
2. Clicking the button opens a dialog to compose notifications
3. Admins can choose to send to all users or specific users
4. Notifications are sent via Firebase Cloud Functions

### For Users:
1. Users receive push notifications on their devices
2. Local notifications are shown when the app is in foreground
3. Notifications are handled when the app is in background or terminated

## Cloud Functions Available

1. **sendNotificationToAllUsers**: Sends notification to all users with FCM tokens
2. **sendNotificationToUser**: Sends notification to a specific user
3. **onContractRegistered**: Automatically sends notification when a contract is registered
4. **onPaymentMade**: Automatically sends notification when a payment is made

## Testing

1. Make sure you have at least one user with `type: 'admin'`
2. Login as an admin user
3. You should see the notification button in the dashboard
4. Click the button and try sending a test notification
5. Check the Firebase Functions logs for any errors

## Troubleshooting

### Common Issues:

1. **Notification button not visible**: Check if the user's `type` field is set to 'admin'
2. **Notifications not received**: Check if FCM tokens are being saved to user documents
3. **Cloud Functions errors**: Check Firebase Functions logs in the Firebase Console
4. **Permission denied**: Make sure the user is authenticated and has admin privileges

### Debug Steps:

1. Check Firebase Console > Functions for error logs
2. Check Firestore for user documents and FCM tokens
3. Test with Firebase Console > Cloud Messaging
4. Check device notification permissions

## Future Enhancements

- Add user selection dropdown for specific user notifications
- Add notification history/logs
- Add notification templates
- Add scheduled notifications
- Add notification categories
- Add rich notifications with images

## Security Notes

- Only users with `type: 'admin'` can send notifications
- All Cloud Functions verify admin privileges
- FCM tokens are automatically managed
- Notification logs are stored in Firestore for audit purposes
