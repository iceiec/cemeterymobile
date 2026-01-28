import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/contract_expiration_service.dart';
import 'notifications_model.dart';
export 'notifications_model.dart';

class NotificationsWidget extends StatefulWidget {
  const NotificationsWidget({super.key});

  static String routeName = 'Notifications';
  static String routePath = '/notifications';

  @override
  State<NotificationsWidget> createState() => _NotificationsWidgetState();
}

class _NotificationsWidgetState extends State<NotificationsWidget>
    with TickerProviderStateMixin {
  late NotificationsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationsModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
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
                leading: Container(
                  margin: EdgeInsets.only(left: 8.0),
                  child: FlutterFlowIconButton(
                    borderColor: Color(0xFFE8F5E8),
                    borderRadius: 16.0,
                    borderWidth: 2.0,
                    buttonSize: 48.0,
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFF1B5E20),
                      size: 24.0,
                    ),
                    onPressed: () async {
                      context.pop();
                    },
                  ),
                ),
                title: Text(
                  'Notifications',
                  style: GoogleFonts.interTight(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B5E20),
                    letterSpacing: -0.5,
                  ),
                ),
                actions: [
                  // Mark all as read button
                  Container(
                    margin: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                    child: FlutterFlowIconButton(
                      borderColor: Color(0xFFE8F5E8),
                      borderRadius: 16.0,
                      borderWidth: 2.0,
                      buttonSize: 48.0,
                      icon: Icon(
                        Icons.done_all_rounded,
                        color: Color(0xFF1B5E20),
                        size: 24.0,
                      ),
                      onPressed: () async {
                        await _markAllAsRead();
                      },
                    ),
                  ),
                ],
                centerTitle: true,
                toolbarHeight: 80.0,
                elevation: 0.0,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24.0),
                    bottomRight: Radius.circular(24.0),
                  ),
                ),
              )
            : null,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                width: double.infinity,
                margin: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 16.0),
                padding: EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFE8F5E8),
                      Color(0xFFF1F8F1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x15000000),
                      blurRadius: 20.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.notifications_rounded,
                      size: 32.0,
                      color: Color(0xFF1B5E20),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Contract Reminders',
                            style: GoogleFonts.interTight(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                          SizedBox(height: 4.0),
                          Text(
                            'Stay updated with your contract status',
                            style: GoogleFonts.inter(
                              fontSize: 14.0,
                              color: Color(0xFF757575),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // User Notification Message from Users Table
              AuthUserStreamWidget(
                builder: (context) {
                  final userNotification = currentUserDocument?.snapshotData['notification'] as String?;
                  
                  if (userNotification != null && userNotification.isNotEmpty) {
                    return Container(
                      width: double.infinity,
                      margin: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 16.0),
                      padding: EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: Color(0xFFD32F2F),
                          width: 1.0,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x15000000),
                            blurRadius: 20.0,
                            offset: Offset(0.0, 8.0),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.notification_important_rounded,
                                color: Color(0xFFD32F2F),
                                size: 20.0,
                              ),
                              SizedBox(width: 12.0),
                              Expanded(
                                child: Text(
                                  'Important Notification',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFD32F2F),
                                  ),
                                ),
                              ),
                              // Remove button
                              FlutterFlowIconButton(
                                borderColor: Color(0xFFD32F2F),
                                borderRadius: 8.0,
                                borderWidth: 1.0,
                                buttonSize: 36.0,
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: Color(0xFFD32F2F),
                                  size: 18.0,
                                ),
                                onPressed: () async {
                                  await _showRemoveConfirmationDialog();
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 16.0),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: Color(0xFFE0E0E0),
                                width: 1.0,
                              ),
                            ),
                            child: Text(
                              userNotification,
                              style: GoogleFonts.inter(
                                fontSize: 14.0,
                                color: Color(0xFF424242),
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),

              // Notifications List
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 24.0),
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('notifications')
                        .where('userId', isEqualTo: currentUserReference?.id)
                        .orderBy('sentAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Container(
                            padding: EdgeInsets.all(32.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x15000000),
                                  blurRadius: 24.0,
                                  offset: Offset(0.0, 12.0),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                                ),
                                SizedBox(height: 16.0),
                                Text(
                                  'Loading notifications...',
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    color: Color(0xFF1B5E20),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(
                          child: Container(
                            padding: EdgeInsets.all(32.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x15000000),
                                  blurRadius: 20.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.notifications_none_rounded,
                                  size: 48.0,
                                  color: Color(0xFF1B5E20),
                                ),
                                SizedBox(height: 24.0),
                                Text(
                                  'No Notifications',
                                  style: GoogleFonts.interTight(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  'You\'re all caught up! No contract reminders at the moment.',
                                  style: GoogleFonts.inter(
                                    fontSize: 14.0,
                                    color: Color(0xFF757575),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final notifications = snapshot.data!.docs;

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.vertical,
                        itemCount: notifications.length,
                        itemBuilder: (context, notificationIndex) {
                          final notification = notifications[notificationIndex];
                          final notificationData = notification.data() as Map<String, dynamic>;
                          
                          return Container(
                            margin: EdgeInsets.only(bottom: 16.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 20.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20.0),
                                onTap: () async {
                                  await _markAsRead(notification.id);
                                },
                                child: Padding(
                                  padding: EdgeInsets.all(20.0),
                                  child: Row(
                                    children: [
                                      // Notification Icon
                                      Icon(
                                        notificationData['type'] == 'contract_reminder'
                                            ? Icons.notification_important_rounded
                                            : notificationData['type'] == 'visitor_log'
                                                ? Icons.person_add_rounded
                                                : Icons.campaign_rounded,
                                        size: 24.0,
                                        color: notificationData['type'] == 'contract_reminder'
                                            ? Color(0xFFD32F2F)
                                            : notificationData['type'] == 'visitor_log'
                                                ? Color(0xFF2196F3)
                                                : Color(0xFF1B5E20),
                                      ),
                                      SizedBox(width: 16.0),
                                      
                                      // Notification Content
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              notificationData['title'] ?? 'Notification',
                                              style: GoogleFonts.inter(
                                                fontSize: 16.0,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF1B5E20),
                                              ),
                                            ),
                                            SizedBox(height: 4.0),
                                            Text(
                                              notificationData['body'] ?? '',
                                              style: GoogleFonts.inter(
                                                fontSize: 14.0,
                                                color: Color(0xFF757575),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 8.0),
                                            Text(
                                              _formatTimestamp(notificationData['sentAt']),
                                              style: GoogleFonts.inter(
                                                fontSize: 12.0,
                                                color: Color(0xFF9E9E9E),
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      
                                      // Mark as read button
                                      Container(
                                        margin: EdgeInsets.only(left: 12.0),
                                        child: FlutterFlowIconButton(
                                          borderColor: Color(0xFFE8F5E8),
                                          borderRadius: 12.0,
                                          borderWidth: 1.0,
                                          buttonSize: 40.0,
                                          icon: Icon(
                                            Icons.check_rounded,
                                            color: Color(0xFF1B5E20),
                                            size: 20.0,
                                          ),
                                          onPressed: () async {
                                            await _markAsRead(notification.id);
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ).animateOnPageLoad(
                            AnimationInfo(
                              trigger: AnimationTrigger.onPageLoad,
                              effectsBuilder: () => [
                                FadeEffect(
                                  curve: Curves.easeInOut,
                                  delay: (notificationIndex * 100).ms,
                                  duration: 600.0.ms,
                                  begin: 0.0,
                                  end: 1.0,
                                ),
                                MoveEffect(
                                  curve: Curves.easeInOut,
                                  delay: (notificationIndex * 100).ms,
                                  duration: 600.0.ms,
                                  begin: Offset(30.0, 0.0),
                                  end: Offset(0.0, 0.0),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Mark notification as read
  Future<void> _markAsRead(String notificationId) async {
    try {
      // Mark notification as read
      await FirebaseFirestore.instance
          .collection('notifications')
          .doc(notificationId)
          .update({
        'read': true,
        'readAt': FieldValue.serverTimestamp(),
      });

      // Set user's notifTrue to true (remove from reminder list)
      if (currentUserReference != null) {
        await currentUserReference!.update({
          'notifTrue': true,
        });
      }

      // Show success feedback
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Notification marked as read',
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
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error marking notification as read: $e');
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error marking notification as read',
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
  }

  // Mark all notifications as read
  Future<void> _markAllAsRead() async {
    try {
      final notificationsSnapshot = await FirebaseFirestore.instance
          .collection('notifications')
          .where('userId', isEqualTo: currentUserReference?.id)
          .where('read', isEqualTo: false)
          .get();

      if (notificationsSnapshot.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'No unread notifications',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            backgroundColor: Color(0xFF757575),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
        );
        return;
      }

      final batch = FirebaseFirestore.instance.batch();
      
      for (final doc in notificationsSnapshot.docs) {
        batch.update(doc.reference, {
          'read': true,
          'readAt': FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();

      // Set user's notifTrue to true (remove from reminder list)
      if (currentUserReference != null) {
        await currentUserReference!.update({
          'notifTrue': true,
        });
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'All notifications marked as read',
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
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error marking all notifications as read: $e');
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error marking notifications as read',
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
  }

  // Show confirmation dialog for removing notification
  Future<void> _showRemoveConfirmationDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_rounded,
                color: Color(0xFFD32F2F),
                size: 24.0,
              ),
              SizedBox(width: 12.0),
              Text(
                'Remove Notification',
                style: GoogleFonts.inter(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                ),
              ),
            ],
          ),
          content: Text(
            'Are you sure you want to remove this important notification? This action cannot be undone.',
            style: GoogleFonts.inter(
              fontSize: 14.0,
              color: Color(0xFF424242),
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF757575),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await _removeImportantNotification();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFD32F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              ),
              child: Text(
                'Remove',
                style: GoogleFonts.inter(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Remove important notification from user document
  Future<void> _removeImportantNotification() async {
    try {
      if (currentUserReference != null) {
        // Use the service to clear the notification and set notifTrue = true
        await ContractExpirationService().clearUserNotification(currentUserReference!.id);

        // Show success feedback
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Important notification removed',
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
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error removing important notification: $e');
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error removing notification',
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
  }

  // Format timestamp for display
  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return 'Just now';
    
    DateTime dateTime;
    if (timestamp is Timestamp) {
      dateTime = timestamp.toDate();
    } else if (timestamp is DateTime) {
      dateTime = timestamp;
    } else {
      return 'Just now';
    }

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

}
