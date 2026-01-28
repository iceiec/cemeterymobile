# Baliwag Cemetery App - Google Play Store Deployment Checklist

## ✅ Completed Tasks
- [x] Updated app name to "Baliwag Cemetery App"
- [x] Updated app description
- [x] Set up logo as app icon for all Android densities
- [x] Built release APK (750.8MB)
- [x] Updated deployment guide

## 📋 Pre-Deployment Checklist

### 1. Google Play Console Setup
- [ ] Create Google Play Console account
- [ ] Pay $25 registration fee
- [ ] Create new app with package name: `com.tombnav.mobile`
- [ ] Set app name: "Baliwag Cemetery App"

### 2. App Assets Required
- [ ] **App Icon (512x512 PNG)**: Use `assets/images/icon.png` resized to 512x512
- [ ] **Screenshots (2-8 images)**:
  - [ ] Main dashboard/home screen
  - [ ] Cemetery map view
  - [ ] Search functionality
  - [ ] Navigation features
  - [ ] Payment screens
  - [ ] Profile/settings
- [ ] **Feature Graphic (1024x500 PNG)**: Banner with app name and key features

### 3. Store Listing Information
- [ ] **App Name**: Baliwag Cemetery App
- [ ] **Short Description**: "Find and navigate to gravesites in Baliwag Cemetery with ease"
- [ ] **Full Description**: Use the provided description from deployment guide
- [ ] **App Category**: Navigation/Maps
- [ ] **Content Rating**: Complete questionnaire (target 13+)
- [ ] **Data Safety**: Complete data safety form

### 4. Technical Requirements
- [ ] **APK Upload**: `build\app\outputs\flutter-apk\app-release.apk` (750.8MB)
- [ ] **Target SDK**: 35 (Android 15)
- [ ] **Min SDK**: 21 (Android 5.0)
- [ ] **Permissions**: Internet, Camera
- [ ] **In-app Purchases**: Yes (for payment features)

### 5. Testing
- [ ] Test APK on multiple Android devices
- [ ] Verify all features work correctly
- [ ] Test payment integration
- [ ] Test offline functionality
- [ ] Test push notifications
- [ ] Verify Firebase services work

### 6. Release Strategy
- [ ] Choose release type: Production, Internal Testing, or Closed Testing
- [ ] For first release, consider Internal Testing
- [ ] Prepare release notes
- [ ] Set up monitoring and analytics

## 🚀 Deployment Steps

1. **Go to Google Play Console**: https://play.google.com/console
2. **Create New App**:
   - App name: Baliwag Cemetery App
   - Package name: com.tombnav.mobile
   - App category: Navigation/Maps
3. **Upload APK**: Upload `build\app\outputs\flutter-apk\app-release.apk`
4. **Complete Store Listing**: Add all required assets and information
5. **Submit for Review**: Review and submit for Google's approval

## 📱 App Details Summary
- **App ID**: com.tombnav.mobile
- **Version**: 1.0.0 (Build 1)
- **Size**: 750.8MB
- **Min SDK**: 21 (Android 5.0)
- **Target SDK**: 35 (Android 15)
- **Permissions**: Internet, Camera
- **Features**: Navigation, Search, Payments, Offline Support

## 🔧 Troubleshooting

### If APK is too large:
- Consider using App Bundle (AAB) format
- Optimize images and assets
- Remove unused dependencies

### If build fails:
- Run `flutter clean`
- Run `flutter pub get`
- Check Android SDK installation
- Run `flutter doctor`

### If Play Console upload fails:
- Check APK size limits
- Verify all required fields are filled
- Ensure assets meet size requirements

## 📞 Support Resources
- [Google Play Console Help](https://support.google.com/googleplay/android-developer/)
- [Flutter Deployment Guide](https://docs.flutter.dev/deployment/android)
- [Android App Bundle Guide](https://developer.android.com/guide/app-bundle)

## 🎉 Post-Launch
- Monitor crash reports in Play Console
- Respond to user reviews
- Update app regularly
- Track performance metrics
- Plan feature updates

---

**Ready to deploy!** Your APK is built and ready at: `build\app\outputs\flutter-apk\app-release.apk`
