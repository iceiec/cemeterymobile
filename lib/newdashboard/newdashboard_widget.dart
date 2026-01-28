import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/contract_expiration_service.dart';
import '../services/audit_trail_service.dart';
import 'newdashboard_model.dart';
export 'newdashboard_model.dart';

// Responsive Design Utilities
class ResponsiveHelper {
  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;
  
  // Device type detection
  static bool isMobile(BuildContext context) => 
    MediaQuery.of(context).size.width < mobileBreakpoint;
  
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }
  
  static bool isDesktop(BuildContext context) => 
    MediaQuery.of(context).size.width >= tabletBreakpoint;
  
  // Responsive value getter
  static T responsiveValue<T>(BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    } else if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }
  
  // Responsive padding
  static EdgeInsets responsivePadding(BuildContext context, {
    required EdgeInsets mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
  }) {
    return responsiveValue(context, mobile: mobile, tablet: tablet, desktop: desktop);
  }
  
  // Responsive margin
  static EdgeInsetsDirectional responsiveMargin(BuildContext context, {
    required EdgeInsetsDirectional mobile,
    EdgeInsetsDirectional? tablet,
    EdgeInsetsDirectional? desktop,
  }) {
    return responsiveValue(context, mobile: mobile, tablet: tablet, desktop: desktop);
  }
  
  // Responsive font size
  static double responsiveFontSize(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return responsiveValue(context, mobile: mobile, tablet: tablet, desktop: desktop);
  }
  
  // Responsive icon size
  static double responsiveIconSize(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return responsiveValue(context, mobile: mobile, tablet: tablet, desktop: desktop);
  }
  
  // Responsive spacing
  static double responsiveSpacing(BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return responsiveValue(context, mobile: mobile, tablet: tablet, desktop: desktop);
  }
}

class NewdashboardWidget extends StatefulWidget {
  const NewdashboardWidget({super.key});

  static String routeName = 'newdashboard';
  static String routePath = '/newdashboard';

  @override
  State<NewdashboardWidget> createState() => _NewdashboardWidgetState();
}

class _NewdashboardWidgetState extends State<NewdashboardWidget>
    with TickerProviderStateMixin {
  late NewdashboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NewdashboardModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(30.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 600.0.ms,
            begin: Offset(30.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 600.0.ms,
            begin: Offset(30.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 450.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 450.0.ms,
            duration: 600.0.ms,
            begin: Offset(30.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

    // Check for contract expirations when dashboard loads
    _checkContractExpirations();
    
    // Log dashboard access
    AuditTrailService().logDashboardAction('ACCESS', details: 'User accessed dashboard');
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  // Check for contract expirations when dashboard loads
  Future<void> _checkContractExpirations() async {
    try {
      // Check for contracts expiring in 1 month
      await ContractExpirationService().checkContractExpirations();
      
      // Check for expired contracts
      await ContractExpirationService().checkExpiredContracts();
      
      if (kDebugMode) {
        print('Contract expiration check completed on dashboard load');
        print('Checked for contracts expiring in 1 month and expired contracts');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking contract expirations on dashboard load: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF8F9FA),
        appBar: responsiveVisibility(
          context: context,
          tabletLandscape: false,
          desktop: false,
        )
            ? AppBar(
                backgroundColor: Colors.white,
                automaticallyImplyLeading: false,
                elevation: 0,
                shadowColor: Color(0x0A000000),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.0),
                    bottomRight: Radius.circular(20.0),
                  ),
                ),
                title: AuthUserStreamWidget(
                  builder: (context) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF757575),
                        ),
                      ),
                      Text(
                        currentUserDisplayName,
                        style: GoogleFonts.interTight(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [],
                centerTitle: false,
                toolbarHeight: 80.0,
              )
            : null,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF8F9FA),
                Colors.white,
              ],
            ),
          ),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Contract Expiration Warning
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .doc(currentUserReference?.id)
                      .snapshots(),
                  builder: (context, userSnapshot) {
                    if (!userSnapshot.hasData) {
                      return SizedBox.shrink();
                    }
                    
                    final userData = userSnapshot.data!.data() as Map<String, dynamic>?;
                    if (userData == null) {
                      return SizedBox.shrink();
                    }
                    
                    // Check if notification is dismissed
                    final notifTrue = userData['notifTrue'] as bool? ?? true;
                    if (notifTrue) {
                      return SizedBox.shrink();
                    }
                    
                    // Check if there's an active notification
                    final notification = userData['notification'] as String?;
                    if (notification == null || notification.isEmpty) {
                      return SizedBox.shrink();
                    }
                    
                    // Check if any contracts are expiring
                    return StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection('registeredDeceasedUser')
                          .where('userID', isEqualTo: currentUserReference?.id)
                          .snapshots(),
                      builder: (context, contractSnapshot) {
                        if (!contractSnapshot.hasData) {
                          return SizedBox.shrink();
                        }
                        
                        final now = DateTime.now();
                        final oneMonthFromNow = DateTime(now.year, now.month + 1, now.day);
                        bool hasExpiringContract = false;
                        
                        for (final doc in contractSnapshot.data!.docs) {
                          final data = doc.data() as Map<String, dynamic>;
                          final expirationDate = data['deceasedDateOfExpiration'] as Timestamp?;
                          
                          if (expirationDate != null) {
                            final expirationDateTime = expirationDate.toDate();
                            if (expirationDateTime.isAfter(now) && expirationDateTime.isBefore(oneMonthFromNow)) {
                              hasExpiringContract = true;
                              break;
                            }
                          }
                        }
                        
                        if (!hasExpiringContract) {
                          return SizedBox.shrink();
                        }
                    
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsetsDirectional.fromSTEB(
                        isMobileWidth(context) ? 16.0 : 24.0,
                        isMobileWidth(context) ? 16.0 : 24.0,
                        isMobileWidth(context) ? 16.0 : 24.0,
                        0.0,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFD32F2F),
                            Color(0xFFE53935),
                            Color(0xFFF44336),
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ),
                        borderRadius: BorderRadius.circular(20.0),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFD32F2F).withOpacity(0.3),
                            blurRadius: 20.0,
                            offset: Offset(0.0, 8.0),
                            spreadRadius: 0.0,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10.0,
                            offset: Offset(0.0, 4.0),
                            spreadRadius: 0.0,
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Background Pattern
                          Positioned(
                            top: -10.0,
                            right: -10.0,
                            child: Container(
                              width: 60.0,
                              height: 60.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                              ),
                            ),
                          ),
                          // Main Content
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 20.0),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(12.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.25),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                      width: 1.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8.0,
                                        offset: Offset(0.0, 4.0),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.warning_rounded,
                                    color: Colors.white,
                                    size: 28.0,
                                  ),
                                ),
                                SizedBox(width: 20.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Contract Expiration Warning',
                                        style: GoogleFonts.inter(
                                          fontSize: 18.0,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                          letterSpacing: 0.2,
                                        ),
                                      ),
                                      SizedBox(height: 6.0),
                                      Text(
                                        'Your contract is due within one month. Please pay now.',
                                        style: GoogleFonts.inter(
                                          fontSize: 14.0,
                                          color: Colors.white.withOpacity(0.95),
                                          fontWeight: FontWeight.w500,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Dismiss Button
                                GestureDetector(
                                  onTap: () async {
                                    // Clear the notification for the current user
                                    await ContractExpirationService().clearUserNotification(currentUserReference?.id ?? '');
                                    
                                    // Log notification dismissal
                                    await AuditTrailService().logDashboardAction('NOTIFICATION_DISMISS', details: 'User dismissed contract expiration notification');
                                    
                                    // Show confirmation message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Notification dismissed',
                                          style: GoogleFonts.inter(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        backgroundColor: Color(0xFF4CAF50),
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                        ),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(12.0),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.25),
                                      borderRadius: BorderRadius.circular(12.0),
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.3),
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.close_rounded,
                                      color: Colors.white,
                                      size: 22.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                      },
                    );
                  },
                ),
                // Hero Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(
                    isMobileWidth(context) ? 16.0 : 24.0,
                    isMobileWidth(context) ? 16.0 : 24.0,
                    isMobileWidth(context) ? 16.0 : 24.0,
                    0.0,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF1B5E20),
                        Color(0xFF2E7D32),
                        Color(0xFF388E3C),
                        Color(0xFF4CAF50),
                      ],
                      stops: [0.0, 0.3, 0.7, 1.0],
                    ),
                    borderRadius: BorderRadius.circular(28.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x30000000),
                        blurRadius: 30.0,
                        offset: Offset(0.0, 15.0),
                        spreadRadius: 0.0,
                      ),
                      BoxShadow(
                        color: Color(0xFF1B5E20).withOpacity(0.3),
                        blurRadius: 20.0,
                        offset: Offset(0.0, 8.0),
                        spreadRadius: -5.0,
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Background Pattern
                      Positioned(
                        top: -20.0,
                        right: -20.0,
                        child: Container(
                          width: 120.0,
                          height: 120.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -30.0,
                        left: -30.0,
                        child: Container(
                          width: 80.0,
                          height: 80.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),
                      ),
                      // Main Content
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          isMobileWidth(context) ? 20.0 : 32.0,
                          isMobileWidth(context) ? 24.0 : 40.0,
                          isMobileWidth(context) ? 20.0 : 32.0,
                          isMobileWidth(context) ? 24.0 : 40.0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(20.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.25),
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.3),
                                      width: 1.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 10.0,
                                        offset: Offset(0.0, 5.0),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.location_on_rounded,
                                    color: Colors.white,
                                    size: 36.0,
                                  ),
                                ),
                                SizedBox(width: 24.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Baliwag City Cemetery',
                                        style: GoogleFonts.interTight(
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                          fontSize: 32.0,
                                          letterSpacing: -0.8,
                                          height: 1.1,
                                        ),
                                      ),
                                      SizedBox(height: 12.0),
                                      Text(
                                        'Explore the cemetery with our new:',
                                        style: GoogleFonts.inter(
                                          color: Colors.white.withOpacity(0.95),
                                          fontSize: 18.0,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: 0.2,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 40.0),
                            // Navigation Mode Toggle
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.08),
                                          blurRadius: 8.0,
                                          offset: Offset(0.0, 4.0),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await AuditTrailService().logNavigationAction('KIOSK_NAVIGATION', details: 'User clicked Kiosk navigation button');
                                        context.pushNamed('cemetery-kiosk-navigation');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: Color(0xFF1B5E20),
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        padding: EdgeInsets.symmetric(vertical: 20.0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'KIOSK',
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14.0,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20.0),
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.08),
                                          blurRadius: 8.0,
                                          offset: Offset(0.0, 4.0),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await AuditTrailService().logNavigationAction('360_NAVIGATION', details: 'User clicked 360° view navigation button');
                                        context.pushNamed('comprehensive-navigation-hub');
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: Color(0xFF1B5E20),
                                        elevation: 0.0,
                                        shadowColor: Colors.transparent,
                                        padding: EdgeInsets.symmetric(vertical: 20.0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '360° VIEW',
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14.0,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Quick Actions Section
                Container(
                  width: double.infinity,
                  margin: EdgeInsetsDirectional.fromSTEB(
                    isMobileWidth(context) ? 16.0 : 24.0,
                    isMobileWidth(context) ? 32.0 : 40.0,
                    isMobileWidth(context) ? 16.0 : 24.0,
                    isMobileWidth(context) ? 16.0 : 24.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28.0),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x10000000),
                        blurRadius: 20.0,
                        offset: Offset(0.0, 8.0),
                        spreadRadius: 0.0,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(
                      isMobileWidth(context) ? 20.0 : 32.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(20.0),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF1B5E20).withOpacity(0.15),
                                    Color(0xFF2E7D32).withOpacity(0.08),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20.0),
                                border: Border.all(
                                  color: Color(0xFF1B5E20).withOpacity(0.2),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF1B5E20).withOpacity(0.1),
                                    blurRadius: 10.0,
                                    offset: Offset(0.0, 4.0),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.flash_on_rounded,
                                color: Color(0xFF1B5E20),
                                size: 32.0,
                              ),
                            ),
                            SizedBox(width: 24.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Quick Actions',
                                    style: GoogleFonts.interTight(
                                      fontSize: 32.0,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1B5E20),
                                      letterSpacing: -0.8,
                                      height: 1.1,
                                    ),
                                  ),
                                  SizedBox(height: 8.0),
                                  Text(
                                    'Access your most used features',
                                    style: GoogleFonts.inter(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF757575),
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 48.0),
                        
                        // 2x2 Grid Layout - Always maintained
                        Column(
                          children: [
                            // First Row
                            IntrinsicHeight(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildActionCard(
                                      context: context,
                                      title: 'Pay Contract',
                                      subtitle: 'Settle payments',
                                      icon: Icons.payment_rounded,
                                      color: Color(0xFF4CAF50),
                                      onTap: () async {
                                        await AuditTrailService().logDashboardAction('PAY_CONTRACT_CLICK', details: 'User clicked Pay Contract from dashboard');
                                        context.pushNamed(PayDeceaseWidget.routeName);
                                      },
                                      animation: animationsMap['containerOnPageLoadAnimation1']!,
                                    ),
                                  ),
                                      SizedBox(width: 16.0),
                                  Expanded(
                                    child: _buildActionCard(
                                      context: context,
                                      title: 'Register Contract',
                                      subtitle: 'New registration',
                                      icon: Icons.person_add_alt_1_rounded,
                                      color: Color(0xFF2196F3),
                                      onTap: () async {
                                        await AuditTrailService().logDashboardAction('REGISTER_CONTRACT_CLICK', details: 'User clicked Register Contract from dashboard');
                                        context.pushNamed(RegisterDeceasedWidget.routeName);
                                      },
                                      animation: animationsMap['containerOnPageLoadAnimation2']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                                SizedBox(height: 16.0),
                            // Second Row
                            IntrinsicHeight(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _buildActionCard(
                                      context: context,
                                      title: 'View Profile',
                                      subtitle: 'Manage account',
                                      icon: Icons.person_search_rounded,
                                      color: Color(0xFF9C27B0),
                                      onTap: () async {
                                        await AuditTrailService().logDashboardAction('VIEW_PROFILE_CLICK', details: 'User clicked View Profile from dashboard');
                                        context.pushNamed(
                                          NewprofileWidget.routeName,
                                          queryParameters: {
                                            'idDecesaed': serializeParam(
                                              (currentUserDocument?.registeredDeceasedID.toList() ?? []).length,
                                              ParamType.int,
                                            ),
                                            'registeredName': serializeParam(
                                              (currentUserDocument?.registeredUser.toList() ?? []).lastOrNull,
                                              ParamType.String,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      animation: animationsMap['containerOnPageLoadAnimation3']!,
                                    ),
                                  ),
                                      SizedBox(width: 16.0),
                                  Expanded(
                                    child: _buildActionCard(
                                      context: context,
                                      title: 'Transaction History',
                                      subtitle: 'View history',
                                      icon: Icons.receipt_long_rounded,
                                      color: Color(0xFFFF9800),
                                      onTap: () async {
                                        await AuditTrailService().logDashboardAction('TRANSACTION_HISTORY_CLICK', details: 'User clicked Transaction History from dashboard');
                                        context.pushNamed(SearchTransactionWidget.routeName);
                                      },
                                      animation: animationsMap['containerOnPageLoadAnimation4']!,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(
                color: Color(0xFFE5E5E5),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            child: Container(
              height: 70.0,
              padding: EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Notification Button
                  AuthUserStreamWidget(
                    builder: (context) {
                      // Check if current user's notifTrue is false
                      bool showNotificationBadge = valueOrDefault(currentUserDocument?.notifTrue, true) == false;
                      
                      return GestureDetector(
                        onTap: () async {
                          if (valueOrDefault(currentUserDocument?.type, '') == 'admin') {
                            // For admin, get count of users needing reminders and show dialog
                            final usersSnapshot = await FirebaseFirestore.instance
                                .collection('users')
                                .where('notifTrue', isEqualTo: false)
                                .get();
                            int reminderCount = usersSnapshot.docs.length;
                            await _showAdminNotificationDialog(context, reminderCount);
                          } else {
                            // For regular users, check if they have contract expiration warning
                            if (showNotificationBadge) {
                              await _showPaymentReminderDialog(context);
                            } else {
                              context.pushNamed('Notifications');
                            }
                          }
                        },
                        child: Container(
                          width: 48.0,
                          height: 48.0,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 48.0,
                                height: 48.0,
                                decoration: BoxDecoration(
                                  color: showNotificationBadge ? Color(0xFFFFEBEE) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Icon(
                                  Icons.notifications_outlined,
                                  color: showNotificationBadge ? Color(0xFFD32F2F) : Color(0xFF666666),
                                  size: 26.0,
                                ),
                              ),
                              // Show notification badge if user's notifTrue is false
                              if (showNotificationBadge)
                                Positioned(
                                  right: 6.0,
                                  top: 6.0,
                                  child: Container(
                                    width: 12.0,
                                    height: 12.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFD32F2F),
                                      borderRadius: BorderRadius.circular(6.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  
                  // AI Chat Button
                  GestureDetector(
                        onTap: () async {
                          await AuditTrailService().logDashboardAction('AI_CHAT_CLICK', details: 'User clicked AI Chat button');
                          context.pushNamed(AiChatPage.routeName);
                        },
                    child: Container(
                      width: 48.0,
                      height: 48.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1B5E20),
                            Color(0xFF2E7D32),
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF1B5E20).withOpacity(0.1),
                            blurRadius: 4.0,
                            offset: Offset(0.0, 2.0),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.chat_bubble_outline_rounded,
                        color: Colors.white,
                        size: 26.0,
                      ),
                    ),
                  ),
                  
                  // Logout Button
                  GestureDetector(
                    onTap: () async {
                      Function() _navigate = () {};
                      var confirmDialogResponse = await showDialog<bool>(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  title: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8.0),
                                        decoration: BoxDecoration(
                                          color: Color(0xFFE8F5E8),
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                        child: Icon(
                                          Icons.logout_rounded,
                                          color: Color(0xFF1B5E20),
                                          size: 24.0,
                                        ),
                                      ),
                                      SizedBox(width: 20.0),
                                      Text(
                                        'Logout',
                                        style: GoogleFonts.interTight(
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF1B5E20),
                                          fontSize: 20.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                  content: Text(
                                    'Are you sure you want to logout from your account?',
                                    style: GoogleFonts.inter(
                                      color: Color(0xFF424242),
                                      fontSize: 16.0,
                                      height: 1.5,
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(
                                          alertDialogContext, false),
                                      child: Text(
                                        'Cancel',
                                        style: GoogleFonts.inter(
                                          color: Color(0xFF757575),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () => Navigator.pop(
                                          alertDialogContext, true),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFF1B5E20),
                                        foregroundColor: Colors.white,
                                        elevation: 0.0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.0),
                                        ),
                                        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                                      ),
                                      child: Text(
                                        'Logout',
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ) ??
                          false;
                      if (confirmDialogResponse) {
                        await AuditTrailService().logAuthAction('LOGOUT', details: 'User logged out from dashboard');
                        GoRouter.of(context).prepareAuthEvent();
                        await authManager.signOut();
                        GoRouter.of(context).clearRedirectLocation();

                        _navigate = () => context.goNamedAuth(
                            EmeWidget.routeName, context.mounted);
                      }

                      _navigate();
                    },
                    child: Container(
                      width: 48.0,
                      height: 48.0,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Icon(
                        Icons.logout_outlined,
                        color: Color(0xFF666666),
                        size: 26.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required AnimationInfo animation,
  }) {
    return Container(
      constraints: BoxConstraints(
        minHeight: 140.0,
        maxHeight: 180.0,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24.0),
          onTap: onTap,
          splashColor: color.withOpacity(0.1),
          highlightColor: color.withOpacity(0.05),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.white.withOpacity(0.95),
                ],
              ),
              borderRadius: BorderRadius.circular(24.0),
              border: Border.all(
                color: color.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.08),
                  blurRadius: 8.0,
                  offset: Offset(0.0, 4.0),
                  spreadRadius: 0.0,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 4.0,
                  offset: Offset(0.0, 2.0),
                  spreadRadius: 0.0,
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56.0,
                    height: 56.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color.withOpacity(0.15),
                          color.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18.0),
                      border: Border.all(
                        color: color.withOpacity(0.2),
                        width: 1.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.1),
                          blurRadius: 4.0,
                          offset: Offset(0.0, 2.0),
                        ),
                      ],
                    ),
                    child: Icon(
                      icon,
                      color: color,
                      size: 28.0,
                    ),
                  ),
                  SizedBox(height: 12.0),
                  Flexible(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                        height: 1.2,
                        letterSpacing: 0.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Flexible(
                    child: Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF757575),
                        height: 1.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).animateOnPageLoad(animation);
  }

  // Admin Notification Dialog
  Future<void> _showAdminNotificationDialog(BuildContext context, int reminderCount) async {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController bodyController = TextEditingController();
    bool sendToAll = true;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return WebViewAware(
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.responsiveValue(
                      context,
                      mobile: 16.0,
                      tablet: 20.0,
                      desktop: 20.0,
                    ),
                  ),
                ),
                title: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(
                        ResponsiveHelper.responsiveValue(
                          context,
                          mobile: 6.0,
                          tablet: 8.0,
                          desktop: 8.0,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F5E8),
                        borderRadius: BorderRadius.circular(
                          ResponsiveHelper.responsiveValue(
                            context,
                            mobile: 10.0,
                            tablet: 12.0,
                            desktop: 12.0,
                          ),
                        ),
                      ),
                      child: Icon(
                        Icons.campaign_rounded,
                        color: Color(0xFF1B5E20),
                        size: ResponsiveHelper.responsiveIconSize(
                          context,
                          mobile: 20.0,
                          tablet: 24.0,
                          desktop: 24.0,
                        ),
                      ),
                    ),
                                      SizedBox(width: 16.0),
                    Expanded(
                      child: Text(
                        'Contract Reminder',
                        style: GoogleFonts.interTight(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B5E20),
                          fontSize: ResponsiveHelper.responsiveFontSize(
                            context,
                            mobile: 18.0,
                            tablet: 20.0,
                            desktop: 20.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                content: Container(
                  width: double.maxFinite,
                  constraints: ResponsiveHelper.isMobile(context) 
                    ? BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.9)
                    : null,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Reminder Count Display
                      Container(
                        padding: EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                            color: Color(0xFFD32F2F),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: Color(0xFFD32F2F),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Icon(
                                Icons.notification_important_rounded,
                                color: Colors.white,
                                size: 20.0,
                              ),
                            ),
                            SizedBox(width: 12.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Contract Reminders Needed',
                                    style: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFD32F2F),
                                    ),
                                  ),
                                  Text(
                                    '$reminderCount users need contract reminders',
                                    style: GoogleFonts.inter(
                                      fontSize: 12.0,
                                      color: Color(0xFF757575),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.0),
                      
                      // Recipient Selection
                      Container(
                        padding: EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Color(0xFFF8F9FA),
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                            color: Color(0xFFE0E0E0),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Send To',
                              style: GoogleFonts.inter(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1B5E20),
                              ),
                            ),
                            SizedBox(height: 12.0),
                            Row(
                              children: [
                                Expanded(
                                  child: RadioListTile<bool>(
                                    title: Text(
                                      'Users Needing Reminders',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        color: Color(0xFF424242),
                                      ),
                                    ),
                                    subtitle: Text(
                                      '($reminderCount users)',
                                      style: GoogleFonts.inter(
                                        fontSize: 12.0,
                                        color: Color(0xFF757575),
                                      ),
                                    ),
                                    value: true,
                                    groupValue: sendToAll,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        sendToAll = value ?? true;
                                      });
                                    },
                                    activeColor: Color(0xFF1B5E20),
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                                Expanded(
                                  child: RadioListTile<bool>(
                                    title: Text(
                                      'All Users',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        color: Color(0xFF424242),
                                      ),
                                    ),
                                    value: false,
                                    groupValue: sendToAll,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        sendToAll = value ?? false;
                                      });
                                    },
                                    activeColor: Color(0xFF1B5E20),
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.0),
                      
                      // Title Field
                      TextFormField(
                        controller: titleController,
                        decoration: InputDecoration(
                          labelText: 'Notification Title',
                          labelStyle: GoogleFonts.inter(
                            color: Color(0xFF1B5E20),
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: 'Enter notification title...',
                          hintStyle: GoogleFonts.inter(
                            color: Color(0xFF9E9E9E),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE0E0E0),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFF1B5E20),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        ),
                        style: GoogleFonts.inter(
                          color: Color(0xFF424242),
                          fontSize: 14.0,
                        ),
                      ),
                      SizedBox(height: 16.0),
                      
                      // Body Field
                      TextFormField(
                        controller: bodyController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Notification Message',
                          labelStyle: GoogleFonts.inter(
                            color: Color(0xFF1B5E20),
                            fontWeight: FontWeight.w500,
                          ),
                          hintText: 'Enter notification message...',
                          hintStyle: GoogleFonts.inter(
                            color: Color(0xFF9E9E9E),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFFE0E0E0),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFF1B5E20),
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        ),
                        style: GoogleFonts.inter(
                          color: Color(0xFF424242),
                          fontSize: 14.0,
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.inter(
                        color: Color(0xFF757575),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (titleController.text.trim().isEmpty || bodyController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Please fill in both title and message',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            backgroundColor: Color(0xFFD32F2F),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                        );
                        return;
                      }

                      try {
                        // Show loading indicator
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              content: Row(
                                children: [
                                  CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                                  ),
                                  SizedBox(width: 20.0),
                                  Text(
                                    'Sending notification...',
                                    style: GoogleFonts.inter(
                                      color: Color(0xFF424242),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );

                        if (sendToAll) {
                          // Send to users needing reminders (notifTrue = false)
                          await _sendContractReminders(
                            title: titleController.text.trim(),
                            body: bodyController.text.trim(),
                          );
                          await AuditTrailService().logAdminAction('SEND_REMINDERS', 
                            details: 'Admin sent contract reminders to users needing reminders',
                            additionalData: {'recipientCount': reminderCount, 'title': titleController.text.trim()}
                          );
                        } else {
                          // Send to all users
                          await _sendToAllUsers(
                            title: titleController.text.trim(),
                            body: bodyController.text.trim(),
                          );
                          await AuditTrailService().logAdminAction('SEND_NOTIFICATIONS_ALL', 
                            details: 'Admin sent notifications to all users',
                            additionalData: {'title': titleController.text.trim()}
                          );
                        }

                        Navigator.pop(context); // Close loading dialog
                        Navigator.pop(context); // Close notification dialog

                        // Show success message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Notification sent successfully!',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            backgroundColor: Color(0xFF4CAF50),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            duration: Duration(seconds: 3),
                          ),
                        );
                      } catch (e) {
                        Navigator.pop(context); // Close loading dialog
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Error sending notification: ${e.toString()}',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            backgroundColor: Color(0xFFD32F2F),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1B5E20),
                      foregroundColor: Colors.white,
                      elevation: 0.0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                    ),
                    child: Text(
                      'Send',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // Send contract reminders to users with notifTrue = false
  Future<void> _sendContractReminders({
    required String title,
    required String body,
  }) async {
    try {
      // Get users who need reminders
      final usersSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('notifTrue', isEqualTo: false)
          .get();

      if (usersSnapshot.docs.isEmpty) {
        return;
      }

      // Create notification records for each user
      final batch = FirebaseFirestore.instance.batch();
      
      for (final userDoc in usersSnapshot.docs) {
        final notificationRef = FirebaseFirestore.instance
            .collection('notifications')
            .doc();
        
        batch.set(notificationRef, {
          'userId': userDoc.id,
          'title': title,
          'body': body,
          'type': 'contract_reminder',
          'sentAt': FieldValue.serverTimestamp(),
          'sentBy': currentUserReference?.id,
          'read': false,
        });
      }

      await batch.commit();
    } catch (e) {
      if (kDebugMode) {
        print('Error sending contract reminders: $e');
      }
      rethrow;
    }
  }

  // Send notifications to all users
  Future<void> _sendToAllUsers({
    required String title,
    required String body,
  }) async {
    try {
      // Get all users
      final usersSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .get();

      if (usersSnapshot.docs.isEmpty) {
        return;
      }

      // Create notification records for each user
      final batch = FirebaseFirestore.instance.batch();
      
      for (final userDoc in usersSnapshot.docs) {
        final notificationRef = FirebaseFirestore.instance
            .collection('notifications')
            .doc();
        
        batch.set(notificationRef, {
          'userId': userDoc.id,
          'title': title,
          'body': body,
          'type': 'admin_notification',
          'sentAt': FieldValue.serverTimestamp(),
          'sentBy': currentUserReference?.id,
          'read': false,
        });
      }

      await batch.commit();
    } catch (e) {
      if (kDebugMode) {
        print('Error sending notifications to all users: $e');
      }
      rethrow;
    }
  }

  // Show payment reminder dialog when notification is clicked
  Future<void> _showPaymentReminderDialog(BuildContext context) async {
    try {
      // Get user's contract information
      final contractsSnapshot = await FirebaseFirestore.instance
          .collection('registeredDeceasedUser')
          .where('userID', isEqualTo: currentUserReference?.id)
          .get();

      if (contractsSnapshot.docs.isEmpty) {
        // No contracts found, redirect to notifications page
        context.pushNamed('Notifications');
        return;
      }

      // Find contracts expiring within one month
      final now = DateTime.now();
      final oneMonthFromNow = DateTime(now.year, now.month + 1, now.day);
      List<Map<String, dynamic>> expiringContracts = [];

      for (final doc in contractsSnapshot.docs) {
        final data = doc.data();
        final expirationDate = data['deceasedDateOfExpiration'] as Timestamp?;
        
        if (expirationDate != null) {
          final expirationDateTime = expirationDate.toDate();
          if (expirationDateTime.isAfter(now) && expirationDateTime.isBefore(oneMonthFromNow)) {
            expiringContracts.add({
              'contractID': data['contractID'],
              'registeredDeceased': data['registeredDeceased'],
              'expirationDate': expirationDateTime,
              'daysRemaining': expirationDateTime.difference(now).inDays,
            });
          }
        }
      }

      if (expiringContracts.isEmpty) {
        // No expiring contracts, redirect to notifications page
        context.pushNamed('Notifications');
        return;
      }

      // Show payment reminder dialog
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return WebViewAware(
            child: AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ResponsiveHelper.responsiveValue(
                    context,
                    mobile: 16.0,
                    tablet: 20.0,
                    desktop: 20.0,
                  ),
                ),
              ),
              title: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(
                      ResponsiveHelper.responsiveValue(
                        context,
                        mobile: 6.0,
                        tablet: 8.0,
                        desktop: 8.0,
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.responsiveValue(
                          context,
                          mobile: 10.0,
                          tablet: 12.0,
                          desktop: 12.0,
                        ),
                      ),
                    ),
                    child: Icon(
                      Icons.warning_rounded,
                      color: Color(0xFFD32F2F),
                      size: ResponsiveHelper.responsiveIconSize(
                        context,
                        mobile: 20.0,
                        tablet: 24.0,
                        desktop: 24.0,
                      ),
                    ),
                  ),
                                      SizedBox(width: 16.0),
                  Expanded(
                    child: Text(
                      'Payment Reminder',
                      style: GoogleFonts.interTight(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFD32F2F),
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 18.0,
                          tablet: 20.0,
                          desktop: 20.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              content: Container(
                width: double.maxFinite,
                constraints: ResponsiveHelper.isMobile(context) 
                  ? BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.9)
                  : null,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your contract(s) are due for payment within one month:',
                      style: GoogleFonts.inter(
                        fontSize: 16.0,
                        color: Color(0xFF424242),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    
                    // List of expiring contracts
                    ...expiringContracts.map((contract) => Container(
                      margin: EdgeInsets.only(bottom: 12.0),
                      padding: EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: Color(0xFFD32F2F),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.person_rounded,
                                color: Color(0xFFD32F2F),
                                size: 20.0,
                              ),
                              SizedBox(width: 8.0),
                              Expanded(
                                child: Text(
                                  contract['registeredDeceased'] ?? 'Unknown',
                                  style: GoogleFonts.inter(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFD32F2F),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.0),
                          Row(
                            children: [
                              Icon(
                                Icons.receipt_rounded,
                                color: Color(0xFF757575),
                                size: 16.0,
                              ),
                              SizedBox(width: 8.0),
                              Text(
                                'Contract ID: ${contract['contractID']}',
                                style: GoogleFonts.inter(
                                  fontSize: 12.0,
                                  color: Color(0xFF757575),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.0),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule_rounded,
                                color: Color(0xFF757575),
                                size: 16.0,
                              ),
                              SizedBox(width: 8.0),
                              Text(
                                '${contract['daysRemaining']} days remaining',
                                style: GoogleFonts.inter(
                                  fontSize: 12.0,
                                  color: Color(0xFF757575),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )).toList(),
                    
                    SizedBox(height: 16.0),
                    Container(
                      padding: EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F5E8),
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: Color(0xFF1B5E20),
                          width: 1.0,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_rounded,
                            color: Color(0xFF1B5E20),
                            size: 20.0,
                          ),
                          SizedBox(width: 8.0),
                          Expanded(
                            child: Text(
                              'Please make your payment to avoid contract expiration.',
                              style: GoogleFonts.inter(
                                fontSize: 12.0,
                                color: Color(0xFF1B5E20),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    context.pushNamed('Notifications');
                  },
                  child: Text(
                    'View All Notifications',
                    style: GoogleFonts.inter(
                      color: Color(0xFF757575),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await AuditTrailService().logDashboardAction('PAY_NOW_FROM_REMINDER', details: 'User clicked Pay Now from payment reminder dialog');
                    Navigator.pop(context);
                    context.pushNamed(PayDeceaseWidget.routeName);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD32F2F),
                    foregroundColor: Colors.white,
                    elevation: 0.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                  ),
                  child: Text(
                    'Pay Now',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error showing payment reminder dialog: $e');
      }
      // Fallback to notifications page
      context.pushNamed('Notifications');
    }
  }

}
