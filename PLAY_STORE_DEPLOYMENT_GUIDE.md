# Google Play Store Deployment Guide
## Baliwag Cemetery App

### ✅ Completed Steps
1. **App Configuration**: Updated app metadata and version
2. **Release Build**: Generated signed APK (750MB) at `build\app\outputs\flutter-apk\app-release.apk`

### 📋 Next Steps for Play Store Deployment

#### 1. Google Play Console Setup
- Go to [Google Play Console](https://play.google.com/console)
- Sign in with your Google account
- Pay the one-time $25 registration fee
- Create a new app

#### 2. App Information Required
- **App Name**: Baliwag Cemetery App
- **Package Name**: com.tombnav.mobile
- **App Category**: Navigation/Maps
- **Content Rating**: Complete the content rating questionnaire

#### 3. Store Listing Assets Needed
Create these assets for your Play Store listing:

**App Icon** (512x512 PNG):
- Use the provided icon.png from assets/images/icon.png
- Resize to 512x512 pixels for Play Store
- Should match your app's launcher icon

**Screenshots** (at least 2, recommended 8):
- Phone screenshots (1080x1920 or similar)
- Tablet screenshots (if applicable)
- Show key features: navigation, search, map view, etc.

**Feature Graphic** (1024x500 PNG):
- Banner image for the Play Store listing
- Should showcase your app's main features

**Short Description** (80 characters max):
- "Find and navigate to gravesites in Baliwag Cemetery with ease"

**Full Description** (4000 characters max):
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

#### 4. App Content & Privacy
- **Data Safety**: Complete the data safety form
- **Target Audience**: 13+ (or appropriate age)
- **Ads**: Specify if your app contains ads
- **In-app Purchases**: Yes (for payment features)

#### 5. Release Management
- Upload your APK: `build\app\outputs\flutter-apk\app-release.apk`
- Choose release type: Production, Internal Testing, or Closed Testing
- For first release, consider starting with Internal Testing

#### 6. Pre-Launch Checklist
- [ ] Test the APK on multiple devices
- [ ] Verify all features work correctly
- [ ] Check that Firebase services are properly configured
- [ ] Ensure payment integration works
- [ ] Test offline functionality
- [ ] Verify push notifications work

#### 7. Upload Process
1. Go to Play Console → Your App → Production
2. Click "Create new release"
3. Upload the APK file
4. Add release notes
5. Review and roll out

### 🔧 Troubleshooting

**If AAB build fails:**
- The APK format works fine for Play Store
- AAB is preferred but not required
- You can upload APK and convert to AAB later

**Android Toolchain Issues:**
- Install Android Studio command-line tools
- Run `flutter doctor --android-licenses`
- This will help with future AAB builds

### 📱 App Details Summary
- **App ID**: com.tombnav.mobile
- **Version**: 1.0.0 (Build 1)
- **Size**: ~750MB
- **Min SDK**: 21 (Android 5.0)
- **Target SDK**: 35 (Android 15)
- **Permissions**: Internet, Camera

### 🚀 Post-Launch
- Monitor crash reports in Play Console
- Respond to user reviews
- Update app regularly with new features
- Use Play Console analytics to track performance

### 📞 Support
If you encounter issues during deployment:
1. Check Play Console Help Center
2. Review Flutter documentation for Play Store deployment
3. Ensure all required assets are properly formatted

Good luck with your Play Store deployment! 🎉
