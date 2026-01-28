import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../backend/backend.dart';
import '../flutter_flow/flutter_flow_util.dart';
import 'audit_trail_viewer_model.dart';
export 'audit_trail_viewer_model.dart';

class AuditTrailViewerWidget extends StatefulWidget {
  const AuditTrailViewerWidget({super.key});

  static String routeName = 'AuditTrailViewer';
  static String routePath = '/audit-trail-viewer';

  @override
  State<AuditTrailViewerWidget> createState() => _AuditTrailViewerWidgetState();
}

class _AuditTrailViewerWidgetState extends State<AuditTrailViewerWidget>
    with TickerProviderStateMixin {
  late AuditTrailViewerModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'ALL';
  List<String> _filterOptions = ['ALL', 'DASHBOARD', 'PAYMENT', 'REGISTRATION', 'PROFILE', 'AUTH', 'ADMIN', 'NAVIGATION'];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuditTrailViewerModel());
  }

  @override
  void dispose() {
    _model.dispose();
    _searchController.dispose();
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
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: Container(
            margin: EdgeInsets.only(left: 8.0),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF1B5E20),
                size: 24.0,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          title: Text(
            'Audit Trail',
            style: GoogleFonts.interTight(
              fontSize: 20.0,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B5E20),
            ),
          ),
          centerTitle: true,
          elevation: 0.0,
          shadowColor: Colors.transparent,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            children: [
              // Header Section
              Container(
                width: double.infinity,
                margin: EdgeInsets.all(16.0),
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1B5E20),
                      Color(0xFF2E7D32),
                      Color(0xFF388E3C),
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x20000000),
                      blurRadius: 20.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Icon(
                        Icons.history_rounded,
                        color: Colors.white,
                        size: 24.0,
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'System Audit Trail',
                            style: GoogleFonts.interTight(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4.0),
                          Text(
                            'Track all user actions and system events',
                            style: GoogleFonts.inter(
                              fontSize: 14.0,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Filter and Search Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    // Filter Dropdown
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(color: Color(0xFFE0E0E0)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedFilter,
                            isExpanded: true,
                            items: _filterOptions.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text(
                                    value,
                                    style: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              setState(() {
                                _selectedFilter = newValue!;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.0),
                    // Search Field
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search audit logs...',
                          hintStyle: GoogleFonts.inter(
                            color: Color(0xFF9E9E9E),
                            fontSize: 14.0,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: Color(0xFF1B5E20),
                            size: 20.0,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF1B5E20), width: 2.0),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.0),

              // Audit Trail List
              Expanded(
                child: StreamBuilder<List<AuditRecord>>(
                  stream: _getAuditStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                        ),
                      );
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Container(
                          padding: EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.history_rounded,
                                size: 64.0,
                                color: Color(0xFF9E9E9E),
                              ),
                              SizedBox(height: 16.0),
                              Text(
                                'No audit logs found',
                                style: GoogleFonts.inter(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF424242),
                                ),
                              ),
                              SizedBox(height: 8.0),
                              Text(
                                'Audit logs will appear here as users perform actions',
                                style: GoogleFonts.inter(
                                  fontSize: 14.0,
                                  color: Color(0xFF757575),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final auditLogs = snapshot.data!;
                    final filteredLogs = _filterLogs(auditLogs);

                    return ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: filteredLogs.length,
                      itemBuilder: (context, index) {
                        final log = filteredLogs[index];
                        return _buildAuditLogCard(log);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Stream<List<AuditRecord>> _getAuditStream() {
    Query query = AuditRecord.collection.orderBy('timestamp', descending: true).limit(100);
    
    if (_selectedFilter != 'ALL') {
      query = query.where('action', isGreaterThanOrEqualTo: _selectedFilter)
                   .where('action', isLessThan: _selectedFilter + 'z');
    }
    
    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => AuditRecord.fromSnapshot(doc)).toList();
    });
  }

  List<AuditRecord> _filterLogs(List<AuditRecord> logs) {
    if (_searchController.text.isEmpty) {
      return logs;
    }

    final searchQuery = _searchController.text.toLowerCase();
    return logs.where((log) {
      return log.name.toLowerCase().contains(searchQuery) ||
             log.action.toLowerCase().contains(searchQuery) ||
             log.details.toLowerCase().contains(searchQuery) ||
             log.userEmail.toLowerCase().contains(searchQuery);
    }).toList();
  }

  Widget _buildAuditLogCard(AuditRecord log) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Color(0xFFE0E0E0)),
        boxShadow: [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8.0,
            offset: Offset(0.0, 2.0),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                    color: _getActionColor(log.action).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Icon(
                    _getActionIcon(log.action),
                    size: 16.0,
                    color: _getActionColor(log.action),
                  ),
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        log.action,
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      Text(
                        log.name,
                        style: GoogleFonts.inter(
                          fontSize: 12.0,
                          color: Color(0xFF757575),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  _formatTimestamp(log.timestamp),
                  style: GoogleFonts.inter(
                    fontSize: 11.0,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ],
            ),

            if (log.details.isNotEmpty) ...[
              SizedBox(height: 8.0),
              Text(
                log.details,
                style: GoogleFonts.inter(
                  fontSize: 13.0,
                  color: Color(0xFF424242),
                ),
              ),
            ],

            SizedBox(height: 8.0),

            // Details Row
            Row(
              children: [
                if (log.userEmail.isNotEmpty) ...[
                  Icon(Icons.email_rounded, size: 12.0, color: Color(0xFF757575)),
                  SizedBox(width: 4.0),
                  Text(
                    log.userEmail,
                    style: GoogleFonts.inter(
                      fontSize: 11.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                  SizedBox(width: 16.0),
                ],
                if (log.publicIp.isNotEmpty && log.publicIp != 'unknown') ...[
                  Icon(Icons.public_rounded, size: 12.0, color: Color(0xFF757575)),
                  SizedBox(width: 4.0),
                  Text(
                    'Public: ${log.publicIp}',
                    style: GoogleFonts.inter(
                      fontSize: 11.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                  SizedBox(width: 12.0),
                ],
                if (log.localIp.isNotEmpty && log.localIp != 'unknown') ...[
                  Icon(Icons.home_rounded, size: 12.0, color: Color(0xFF757575)),
                  SizedBox(width: 4.0),
                  Text(
                    'Local: ${log.localIp}',
                    style: GoogleFonts.inter(
                      fontSize: 11.0,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ],
            ),

            // IP Location Row (if available)
            if (log.ipLocation.isNotEmpty && log.ipLocation != 'unknown') ...[
              SizedBox(height: 4.0),
              Row(
                children: [
                  Icon(Icons.location_on_rounded, size: 12.0, color: Color(0xFF757575)),
                  SizedBox(width: 4.0),
                  Expanded(
                    child: Text(
                      'Location: ${log.ipLocation}',
                      style: GoogleFonts.inter(
                        fontSize: 11.0,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getActionColor(String action) {
    if (action.startsWith('DASHBOARD')) return Color(0xFF2196F3);
    if (action.startsWith('PAYMENT')) return Color(0xFF4CAF50);
    if (action.startsWith('REGISTRATION')) return Color(0xFF9C27B0);
    if (action.startsWith('PROFILE')) return Color(0xFFFF9800);
    if (action.startsWith('AUTH')) return Color(0xFFF44336);
    if (action.startsWith('ADMIN')) return Color(0xFF795548);
    if (action.startsWith('NAVIGATION')) return Color(0xFF607D8B);
    return Color(0xFF9E9E9E);
  }

  IconData _getActionIcon(String action) {
    if (action.startsWith('DASHBOARD')) return Icons.dashboard_rounded;
    if (action.startsWith('PAYMENT')) return Icons.payment_rounded;
    if (action.startsWith('REGISTRATION')) return Icons.person_add_rounded;
    if (action.startsWith('PROFILE')) return Icons.person_rounded;
    if (action.startsWith('AUTH')) return Icons.lock_rounded;
    if (action.startsWith('ADMIN')) return Icons.admin_panel_settings_rounded;
    if (action.startsWith('NAVIGATION')) return Icons.navigation_rounded;
    return Icons.info_rounded;
  }

  String _formatTimestamp(DateTime? timestamp) {
    if (timestamp == null) return 'Unknown';
    
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
