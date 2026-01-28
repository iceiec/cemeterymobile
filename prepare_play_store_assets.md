# Play Store Assets Preparation Guide

## Required Assets for Google Play Store

### 1. App Icon (512x512 PNG)
- **Source**: `assets/images/icon.png`
- **Required Size**: 512x512 pixels
- **Format**: PNG with transparent background
- **Action**: Resize your icon.png to 512x512 pixels

### 2. Screenshots (Minimum 2, Recommended 8)
- **Phone Screenshots**: 1080x1920 pixels or similar
- **Tablet Screenshots**: 1200x1920 pixels (if applicable)
- **Content**: Show key app features:
  - Main dashboard/home screen
  - Cemetery map view
  - Search functionality
  - Navigation features
  - Payment/transaction screens
  - Profile/settings screens

### 3. Feature Graphic (1024x500 PNG)
- **Size**: 1024x500 pixels
- **Content**: Banner showcasing main app features
- **Text**: "Baliwag Cemetery App - Find & Navigate Gravesites"

### 4. App Store Listing Details

#### App Name
- **Display Name**: Baliwag Cemetery App
- **Package Name**: com.tombnav.mobile

#### Short Description (80 characters max)
"Find and navigate to gravesites in Baliwag Cemetery with ease"

#### Full Description (4000 characters max)
```
Baliwag Cemetery App is your digital companion for finding and navigating to gravesites in Baliwag Cemetery.

Key Features:
🗺️ Interactive Cemetery Map - Navigate through the cemetery with ease
🔍 Search Functionality - Find specific gravesites quickly
📍 GPS Navigation - Get directions to any location
📱 Offline Capability - Works even without internet connection
💳 Payment Integration - Handle cemetery fees and transactions
🔐 Secure Authentication - Protect your personal information
📊 Transaction History - Keep track of all your payments
🔔 Push Notifications - Stay updated with important information

Perfect for:
- Family members visiting loved ones
- Cemetery staff managing records
- Anyone needing to locate specific gravesites

Download now and make your cemetery visits stress-free!
```

### 5. Content Rating
- **Target Audience**: 13+ (or appropriate age)
- **Contains Ads**: No
- **In-app Purchases**: Yes (for payment features)

### 6. Data Safety
Complete the data safety form in Google Play Console:
- Data collection practices
- Data sharing policies
- Security measures

## Quick Asset Creation Tips

1. **For Screenshots**: Run your app on a device/emulator and take screenshots
2. **For Feature Graphic**: Use your logo and add text overlay
3. **For App Icon**: Use your existing logo.png and resize to 512x512

## Next Steps

1. Create all required assets
2. Go to [Google Play Console](https://play.google.com/console)
3. Pay the $25 registration fee
4. Create new app with package name: com.tombnav.mobile
5. Upload your APK: `build\app\outputs\flutter-apk\app-release.apk`
6. Complete store listing with all assets
7. Submit for review

Your APK is ready at: `build\app\outputs\flutter-apk\app-release.apk` (750.8MB)
