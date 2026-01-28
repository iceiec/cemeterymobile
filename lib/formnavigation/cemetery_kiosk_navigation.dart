import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'updated_comprehensive_tomb_database.dart';
import 'kiosk_coordinates_backend.dart';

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

class CemeteryKioskNavigation extends StatefulWidget {
  const CemeteryKioskNavigation({Key? key}) : super(key: key);

  static String routeName = 'cemetery-kiosk-navigation';
  static String routePath = '/cemetery-kiosk-navigation';

  @override
  _CemeteryKioskNavigationState createState() => _CemeteryKioskNavigationState();
}

class _CemeteryKioskNavigationState extends State<CemeteryKioskNavigation>
    with TickerProviderStateMixin {
  
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  Map<String, dynamic>? _selectedTomb;
  Map<String, dynamic>? _selectedKiosk;
  
  // Transform controller for map interactions
  final TransformationController _transformationController = TransformationController();

  // Path animation
  late AnimationController _pathAnimationController;
  late Animation<double> _pathAnimation;
  bool _showPath = false;

  // Zoom levels for better visualization
  double _currentZoom = 1.91; // Start at 191% zoom

  @override
  void initState() {
    super.initState();
    _pathAnimationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _pathAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pathAnimationController,
      curve: Curves.easeInOut,
    ));
    
    // Initialize transformation controller with 191% zoom, centered on the middle intersection
    _transformationController.value = Matrix4.identity()
      ..translate(-0.2, -0.2) // Center on the middle intersection (C block)
      ..scale(1.91);
    
    // Start repeating waypoint animation every 1 second
    _startRepeatingAnimation();
  }
  
  void _startRepeatingAnimation() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted && _showPath) {
        _pathAnimationController.reset();
        _pathAnimationController.forward().then((_) {
          _startRepeatingAnimation(); // Repeat after animation completes
        });
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _transformationController.dispose();
    _pathAnimationController.dispose();
    super.dispose();
  }

  void _searchTomb(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _selectedTomb = null;
        _selectedKiosk = null;
      });
      return;
    }

    // Search for actual tomb names from the updated comprehensive database
    final tombResults = UpdatedComprehensiveTombDatabase.searchTombs(query);
    
    setState(() {
      _searchResults = tombResults;
      _selectedTomb = null;
      _selectedKiosk = null;
    });
  }


  void _selectTomb(Map<String, dynamic> tomb) {
    setState(() {
      _selectedTomb = tomb;
      _selectedKiosk = null;
      _showPath = true;
    });
    _pathAnimationController.reset();
    _pathAnimationController.forward().then((_) {
      _startRepeatingAnimation(); // Start repeating after first animation
    });
  }


  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _selectedTomb = null;
      _selectedKiosk = null;
      _showPath = false;
    });
    _pathAnimationController.reset();
    // Stop repeating animation when clearing search
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation Bar
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Back Button
                  Container(
                    margin: EdgeInsets.only(left: 8.0),
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Color(0xFF1B5E20)),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  
                  // Title
                  Expanded(
                    child: Text(
                      'Cemetery Kiosk Navigation',
                      style: GoogleFonts.interTight(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B5E20),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  // Refresh Button
                  Container(
                    margin: EdgeInsets.only(right: 8.0),
                    child: IconButton(
                      icon: Icon(Icons.refresh, color: Color(0xFF1B5E20)),
                      onPressed: _clearSearch,
                    ),
                  ),
                ],
              ),
            ),

            // Search Bar
            Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _searchTomb,
                decoration: InputDecoration(
                  hintText: 'Search for a person\'s name...',
                  hintStyle: GoogleFonts.inter(
                    color: Colors.grey[500],
                    fontSize: 16,
                  ),
                  prefixIcon: Container(
                    width: 24,
                    height: 24,
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color(0xFF1B5E20),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.search,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                ),
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            
            // Main Content Area
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 800) {
                    // Mobile layout
                    return Column(
                      children: [
                        // Cemetery Map
                        Expanded(
                          flex: 3,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 16),
                            child: _buildSimpleMap(),
                          ),
                        ),
                        
                        // Search Results & Controls
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 16),
                            child: _buildSearchResults(),
                          ),
                        ),
                      ],
                    );
                  } else {
                    return Row(
                      children: [
                        // Cemetery Map
                        Expanded(
                          flex: 3,
                          child: Container(
                            margin: EdgeInsets.all(16),
                            child: _buildSimpleMap(),
                          ),
                        ),
                        
                        // Search Results & Controls
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: EdgeInsets.only(top: 16, right: 16, bottom: 16),
                            child: _buildSearchResults(),
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildSimpleMap() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Stack(
              children: [
            // Interactive map with zoom and pan
            InteractiveViewer(
              transformationController: _transformationController,
              minScale: 0.5,
              maxScale: 3.0,
        child: Stack(
                  children: [
                  // Map image
                  Image.asset(
                    'assets/images/cemetery_kiosk.jpg',
                    fit: BoxFit.contain,
                    width: double.infinity,
                    height: double.infinity,
                    filterQuality: FilterQuality.high,
                    errorBuilder: (context, error, stackTrace) {
                      print('Error loading cemetery map: $error');
                      // Fallback to custom painted map
                      return CustomPaint(
                        painter: SimpleCemeteryMapPainter(),
                        size: Size.infinite,
                      );
                    },
                  ),
                  
                  
                  // Path visualization overlay
                  if (_showPath && (_selectedTomb != null || _selectedKiosk != null))
                    AnimatedBuilder(
                      animation: _pathAnimation,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: PathPainter(
                            selectedTomb: _selectedTomb,
                            selectedKiosk: _selectedKiosk,
                            animationValue: _pathAnimation.value,
                          ),
                          size: Size.infinite,
                        );
                      },
                    ),
                  ],
                ),
            ),
            
            // Zoom controls overlay
        Positioned(
              top: 16,
              right: 16,
              child: _buildZoomControls(),
            ),
            
            // Zoom level indicator
            Positioned(
              top: 16,
              left: 16,
              child: _buildZoomLevelIndicator(),
                ),
              ],
              ),
            ),
    );
  }

  Widget _buildZoomControls() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Fit to Screen Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                _transformationController.value = Matrix4.identity();
                setState(() {
                  _currentZoom = 1.0;
                });
              },
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: Container(
                width: 56,
                height: 48,
                child: Icon(
                  Icons.fit_screen,
                  color: Color(0xFF1B5E20),
                  size: 20,
                ),
              ),
            ),
          ),
          
          // Divider
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          
          // Zoom In Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                final Matrix4 matrix = _transformationController.value.clone();
                matrix.scale(1.5);
                _transformationController.value = matrix;
                setState(() {
                  _currentZoom *= 1.5;
                });
              },
              child: Container(
                width: 56,
                height: 48,
                child: Icon(
                  Icons.zoom_in,
                  color: Color(0xFF1B5E20),
                  size: 22,
                ),
              ),
            ),
          ),
          
          // Divider
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
          
          // Zoom Out Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                final Matrix4 matrix = _transformationController.value.clone();
                matrix.scale(0.7);
                _transformationController.value = matrix;
                setState(() {
                  _currentZoom *= 0.7;
                });
              },
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: Container(
                width: 56,
                height: 48,
                child: Icon(
                  Icons.zoom_out,
                  color: Color(0xFF1B5E20),
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildZoomLevelIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.zoom_in,
            color: Color(0xFF1B5E20),
            size: 18,
          ),
          SizedBox(width: 6),
          Text(
            '${(_currentZoom * 100).toInt()}%',
            style: GoogleFonts.interTight(
              color: Color(0xFF1B5E20),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF1B5E20),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              _selectedTomb != null ? 'Selected Tomb' : 
              _selectedKiosk != null ? 'Selected Kiosk' : 'Search Results',
              style: GoogleFonts.interTight(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Content
          Expanded(
            child: Container(
              constraints: BoxConstraints(
                minHeight: 0,
                maxHeight: double.infinity,
              ),
              child: _selectedTomb != null 
                  ? _buildSelectedTombInfo()
                : _selectedKiosk != null
                  ? _buildSelectedKioskInfo()
                : _buildSearchResultsList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResultsList() {
    // Only show tomb results (actual names from database)
    final allResults = _searchResults;
    
    if (allResults.isEmpty) {
      return SingleChildScrollView(
        child: Container(
          constraints: BoxConstraints(
            minHeight: 200,
            maxHeight: double.infinity,
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.search,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    _searchController.text.isEmpty
                        ? 'Enter a name to search'
                        : 'No results found',
                    style: GoogleFonts.interTight(
                      fontSize: 20,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_searchController.text.isEmpty) ...[
                    SizedBox(height: 12),
                    Text(
                      'Type in the search box to find a person or kiosk',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    _buildDatabaseStatistics(),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(20),
      itemCount: allResults.length,
      itemBuilder: (context, index) {
        final item = allResults[index];
        final isSelected = _selectedTomb == item;
        
        return Container(
          margin: EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFE8F5E8) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Color(0xFF1B5E20) : Colors.grey[200]!,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _selectTomb(item),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isSelected ? Color(0xFF1B5E20) : Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? Color(0xFF1B5E20) : Colors.grey[300]!,
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.location_on,
                        color: isSelected ? Colors.white : Color(0xFF1B5E20),
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? 'Unknown',
                            style: GoogleFonts.interTight(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1B5E20),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6),
                          Text(
                            item['location'] ?? 'Unknown Location',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (item['birthDate'] != null || item['deathDate'] != null) ...[
                            SizedBox(height: 4),
                            Text(
                              '${item['birthDate'] ?? ''} - ${item['deathDate'] ?? ''}',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check_circle,
                        color: Color(0xFF1B5E20),
                        size: 20,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSelectedTombInfo() {
    if (_selectedTomb == null) return Container();
    
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // Name
            Text(
            _selectedTomb!['name'] ?? 'Unknown',
            style: GoogleFonts.inter(
              fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1B5E20),
              ),
            ),
            SizedBox(height: 16),
            
          // Location
          _buildInfoRow('Location', _selectedTomb!['location'] ?? 'Unknown'),
          
          // Birth Date
          if (_selectedTomb!['birthDate'] != null)
            _buildInfoRow('Born', _selectedTomb!['birthDate']),
          
          // Death Date
          if (_selectedTomb!['deathDate'] != null)
            _buildInfoRow('Died', _selectedTomb!['deathDate']),
          
          // Section Info
          if (_selectedTomb!['section'] != null)
            _buildInfoRow('Section', '${_selectedTomb!['section']} ${_selectedTomb!['side']}'),
          
          // Lot Number
          if (_selectedTomb!['lot'] != null)
            _buildInfoRow('Lot', _selectedTomb!['lot'].toString()),
          
          SizedBox(height: 24),
          
          // Clear Selection Button
              Container(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedTomb = null;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1B5E20),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                ),
                child: Text(
                'Clear Selection',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedKioskInfo() {
    if (_selectedKiosk == null) return Container();
    
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // Kiosk ID
            Text(
            _selectedKiosk!['id'] ?? 'Unknown',
            style: GoogleFonts.inter(
              fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1B5E20),
              ),
            ),
            SizedBox(height: 16),
            
          // Section
          _buildInfoRow('Section', _selectedKiosk!['section'] ?? 'Unknown'),
          
          // Lot Number
          _buildInfoRow('Lot Number', _selectedKiosk!['lot'].toString()),
          
          // Coordinates
          _buildInfoRow('Coordinates', '(${_selectedKiosk!['x']}, ${_selectedKiosk!['y']})'),
          
          // Street Area
          _buildInfoRow('Street Area', KioskCoordinatesBackend.getStreetFromKioskSection(_selectedKiosk!['section'])),
          
          SizedBox(height: 24),
          
          // Clear Selection Button
              Container(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedKiosk = null;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1B5E20),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                ),
                child: Text(
                'Clear Selection',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDatabaseStatistics() {
    final stats = _getTombStatistics();
    
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE8F5E8), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFF1B5E20),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.analytics,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              SizedBox(width: 12),
              Text(
                'Database Overview',
                style: GoogleFonts.interTight(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B5E20),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFE8F5E8)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Records:',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      '${stats['totalTombs']}',
                      style: GoogleFonts.interTight(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sections:',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      'MG1, RG2, LS, TS',
                      style: GoogleFonts.interTight(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          Text(
            'Updated with comprehensive tomb data',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[500],
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Get tomb statistics from the updated database
  Map<String, dynamic> _getTombStatistics() {
    final allTombs = UpdatedComprehensiveTombDatabase.getAllTombs();
    
    // Count by section
    final sectionCounts = <String, int>{};
    final sideCounts = <String, int>{};
    
    for (final tomb in allTombs) {
      final section = tomb['section'] as String? ?? 'Unknown';
      final side = tomb['side'] as String? ?? 'Unknown';
      
      sectionCounts[section] = (sectionCounts[section] ?? 0) + 1;
      sideCounts['$section $side'] = (sideCounts['$section $side'] ?? 0) + 1;
    }
    
    return {
      'totalTombs': allTombs.length,
      'sectionCounts': sectionCounts,
      'sideCounts': sideCounts,
    };
  }





  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                      Text(
            label,
                    style: GoogleFonts.inter(
                      fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
                      Text(
            value,
                        style: GoogleFonts.inter(
                          fontSize: 16,
              color: Color(0xFF1B5E20),
                        ),
                      ),
                    ],
                  ),
    );
  }

}

// Custom painter for drawing the path to the selected tomb or kiosk
class PathPainter extends CustomPainter {
  final Map<String, dynamic>? selectedTomb;
  final Map<String, dynamic>? selectedKiosk;
  final double animationValue;

  PathPainter({
    this.selectedTomb,
    this.selectedKiosk,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.red
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Starting point (directly on the gate structure visible in the cemetery map image)
    final startPoint = Offset(size.width * 0.475, size.height * 0.97);
    
    // Calculate destination point based on tomb or kiosk location
    final destinationPoint = _getDestinationPoint(size);
    
    // Calculate waypoint location - horizontally aligned with red circle (destination)
    final waypointLocation = Offset(
      startPoint.dx + (destinationPoint.dx - startPoint.dx) * 0.02, // 50% along the horizontal path
      destinationPoint.dy, // Same Y as destination (horizontally aligned)
    );
    
    // Create path from starting point through waypoint to destination
    final path = Path();
    path.moveTo(startPoint.dx, startPoint.dy);
    
    // Go up from entrance to waypoint (blue circle)
    path.lineTo(waypointLocation.dx, waypointLocation.dy);
    
    // Then go from waypoint to destination (red circle)
    path.lineTo(destinationPoint.dx, destinationPoint.dy);

    // Draw animated dotted path
    final pathMetrics = path.computeMetrics();
    for (final pathMetric in pathMetrics) {
      final totalLength = pathMetric.length * animationValue;
      final dashLength = 8.0;
      final gapLength = 4.0;
      final dashPattern = dashLength + gapLength;
      
      double distance = 0.0;
      while (distance < totalLength) {
        final dashEnd = (distance + dashLength).clamp(0.0, totalLength);
        final dashPath = pathMetric.extractPath(distance, dashEnd);
        canvas.drawPath(dashPath, paint);
        distance += dashPattern;
      }
    }

    // Draw starting point marker at the existing gate in the image
    // The gate is already visible in the cemetery map image
    // Just add a simple marker to indicate the starting point
    
    // Draw entry point indicator (small green dot)
    canvas.drawCircle(startPoint, 6, Paint()..color = Colors.green);
    canvas.drawCircle(startPoint, 4, Paint()..color = Colors.white);
    
    // Draw entrance label (matching "J. Buizon St." from the second image)
    final entranceTextPainter = TextPainter(
      text: TextSpan(
        text: 'J. Buizon St.',
        style: TextStyle(
          color: Colors.black,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    entranceTextPainter.layout();
    entranceTextPainter.paint(
      canvas,
      Offset(
        startPoint.dx - entranceTextPainter.width / 2, // Center below the gate
        startPoint.dy + 15, // Position below the gate
      ),
    );
    
    // Draw waypoint indicator - vertically aligned with red circle (destination)
    canvas.drawCircle(waypointLocation, 3, Paint()..color = Colors.blue);
    canvas.drawCircle(waypointLocation, 2, Paint()..color = Colors.white);

    // Draw destination point marker
    if (animationValue > 0.8) {
      canvas.drawCircle(destinationPoint, 3, Paint()..color = Colors.red);
      canvas.drawCircle(destinationPoint, 2, Paint()..color = Colors.white);
      
      // Get the display name for the label
      String displayName = '';
      if (selectedTomb != null) {
        displayName = selectedTomb!['name'] ?? 'Unknown';
      } else if (selectedKiosk != null) {
        displayName = selectedKiosk!['id'] ?? 'Unknown';
      }
      
      // Draw name label with background
      final textPainter = TextPainter(
        text: TextSpan(
          text: displayName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      
      // Calculate background rectangle
      final textWidth = textPainter.width;
      final textHeight = textPainter.height;
      final padding = 6.0;
      final backgroundRect = Rect.fromLTWH(
        destinationPoint.dx - textWidth / 2 - padding,
        destinationPoint.dy - 13 - textHeight - padding,
        textWidth + padding * 2,
        textHeight + padding * 1.5,
      );
      
      // Draw background
      canvas.drawRRect(
        RRect.fromRectAndRadius(backgroundRect, Radius.circular(4)),
        Paint()..color = const Color.fromARGB(255, 35, 134, 11).withOpacity(0.8),
      );
      
      // Draw text
      textPainter.paint(
        canvas,
        Offset(
          destinationPoint.dx - textWidth / 2,
          destinationPoint.dy - 13 - textHeight,
        ),
      );
  }
  
    // Direction arrows removed for cleaner dotted line
  }

  Offset _getDestinationPoint(Size size) {
    // Handle kiosk coordinates first (more accurate)
    if (selectedKiosk != null) {
      final kioskX = selectedKiosk!['x'] as int? ?? 0;
      final kioskY = selectedKiosk!['y'] as int? ?? 0;
      
      // Get section-specific offsets
      final section = selectedKiosk!['section'] as String? ?? '';
      final offsets = _getSectionOffsets(section);
      
      // Convert pixel coordinates to relative coordinates using the backend method
      final relativeCoords = KioskCoordinatesBackend.convertToRelativeCoordinates(
        kioskX, 
        kioskY,
        offsetX: offsets['x'] ?? 0, // Section-specific X offset
        offsetY: offsets['y'] ?? 0, // Section-specific Y offset
      );
      
      // Scale to actual canvas size
      final x = size.width * relativeCoords['x']!;
      final y = size.height * relativeCoords['y']!;
      
      return Offset(x, y);
    }
    
    // Handle tomb coordinates (try to use kiosk coordinates if available)
    if (selectedTomb != null) {
      final section = selectedTomb!['section'] ?? 'MG1';
      final lot = selectedTomb!['lot'] ?? 1;
      final side = selectedTomb!['side'] ?? 'GREEN';
      final lotInt = lot as int;
      
      // Try to find corresponding kiosk coordinates first
      String kioskSection = '';
      if (section == 'MG1' && side == 'GREEN') {
        kioskSection = 'MG1 GREEN';
      } else if (section == 'RG2' && side == 'GREEN') {
        kioskSection = 'RG2 GREEN';
      } else if (section == 'LS' && side == 'BLUE') {
        kioskSection = 'LS BLUE';
      } else if (section == 'MG1' && side == 'BLUE') {
        kioskSection = 'MG1 BLUE';
      } else if (section == 'TS' && side == 'YELLOW') {
        kioskSection = 'TS YELLOW';
      } else if (section == 'LS' && side == 'YELLOW') {
        kioskSection = 'LS YELLOW';
      } else if (section == 'RG' && side == 'ORANGE') {
        kioskSection = 'RG ORANGE';
      } else if (section == 'TS' && side == 'ORANGE') {
        kioskSection = 'TS ORANGE';
      }
      
      // If we have a matching kiosk section, try to get kiosk coordinates
      if (kioskSection.isNotEmpty) {
        // Get kiosk coordinates for the specific section
        final kioskCoordinates = KioskCoordinatesBackend.getKioskCoordinatesForSection(kioskSection);
        final kiosk = kioskCoordinates.firstWhere(
          (k) => k['lot'] == lotInt,
          orElse: () => <String, dynamic>{},
        );
        
        if (kiosk.isNotEmpty) {
          final kioskX = kiosk['x'] as int;
          final kioskY = kiosk['y'] as int;
          
          // Get section-specific offsets
          final offsets = _getSectionOffsets(kioskSection);
          
          // Convert pixel coordinates to relative coordinates using the backend method
          final relativeCoords = KioskCoordinatesBackend.convertToRelativeCoordinates(
            kioskX, 
            kioskY,
            offsetX: offsets['x'] ?? 0, // Section-specific X offset
            offsetY: offsets['y'] ?? 0, // Section-specific Y offset
          );
          
          // Scale to actual canvas size
          final x = size.width * relativeCoords['x']!;
          final y = size.height * relativeCoords['y']!;
          
          return Offset(x, y);
        }
      }
      
      // Fallback to existing tomb coordinate logic
      double x = size.width * 0.5; // Default center
      double y = size.height * 0.5; // Default center
      
      // Map sections to actual positions on the cemetery map
      // Based on the real cemetery map layout from the image
      switch (section) {
        case 'MG1':
          // MG1 GREEN sections - Using exact coordinates 929, 1865px
          // Convert to relative coordinates based on map dimensions
          if (lotInt >= 1 && lotInt <= 12) {
            // Convert pixel coordinates to relative positions
            // Map dimensions appear to be approximately 1880x2048 based on UI info
            x = 929.0 / 1880.0; // Convert X coordinate to relative (0.0-1.0)
            y = 1865.0 / 2048.0; // Convert Y coordinate to relative (0.0-1.0)
            
            // Scale to actual canvas size
            x = size.width * x;
            y = size.height * y;
            
            // Add small offsets for different lots within MG1
            switch (lotInt) {
              case 1: break; // Use exact coordinates for lot 1
              case 2: y += size.height * (30.0 / 2048.0); break; // Slight vertical offset
              case 3: y += size.height * (60.0 / 2048.0); break;
              case 4: y += size.height * (90.0 / 2048.0); break;
              case 5: y += size.height * (100.0 / 2048.0); break;
              case 6: y += size.height * (150.0 / 2048.0); break;
              case 7: y += size.height * (180.0 / 2048.0); break;
              case 8: y += size.height * (210.0 / 2048.0); break;
              case 9: y += size.height * (240.0 / 2048.0); break;
              case 10: y += size.height * (270.0 / 2048.0); break;
              case 11: y += size.height * (300.0 / 2048.0); break;
              case 12: y += size.height * (330.0 / 2048.0); break;
              default: y += size.height * ((lotInt - 1) * 30.0 / 2048.0); break; // 30px offset per lot
            }
          }
          break;
        case 'RG2':
          // RG2 GREEN sections - LEFT side of B ST (sections 25-36 visible in image)
          if (lotInt >= 13 && lotInt <= 30) {
            x = size.width * 0.32; // LEFT side of B ST pathway
            // Map to actual section numbers 25-36 (top to bottom)
            final actualSection = 25 + (lotInt - 13);
            y = size.height * (0.25 + (actualSection - 25) * 0.05); // Top to bottom distribution
          }
          break;
        case 'TS':
          // TS sections - top street area
          if (lotInt >= 31 && lotInt <= 40) {
            x = size.width * (0.25 + (lotInt - 31) * 0.05);
            y = size.height * 0.15;
          }
          break;
        case 'LS':
          // LS sections - left street area
          if (lotInt >= 41 && lotInt <= 50) {
            x = size.width * 0.15;
            y = size.height * (0.25 + (lotInt - 41) * 0.04);
          }
          break;
        case 'BS':
          // BS sections - bottom street area
          if (lotInt >= 51 && lotInt <= 60) {
            x = size.width * (0.25 + (lotInt - 51) * 0.05);
            y = size.height * 0.85;
          }
          break;
      }
      
      return Offset(x, y);
    }
    
    // Default center if no selection
    return Offset(size.width * 0.5, size.height * 0.5);
  }


  /// Get section-specific offset adjustments for better positioning
  Map<String, int> _getSectionOffsets(String section) {
    switch (section) {
      case 'MG1 GREEN':
        return {'x': 0, 'y': -100}; // Move MG1 GREEN up by 100px
      case 'RG2 GREEN':
        return {'x': 0, 'y': -230}; // Move RG2 GREEN up by 150px
      case 'LS BLUE':
        return {'x': 0, 'y': -100}; // Move LS BLUE up by 100px
      case 'MG1 BLUE':
        return {'x': 0, 'y': -100}; // Move MG1 BLUE up by 100px
      case 'TS YELLOW':
        return {'x': 0, 'y': -100}; // Move TS YELLOW up by 100px
      case 'LS YELLOW':
        return {'x': 0, 'y': -100}; // Move LS YELLOW up by 100px
      case 'RG ORANGE':
        return {'x': 0, 'y': -50}; // Move RG ORANGE up by 100px
      case 'TS ORANGE':
        return {'x': 0, 'y': -100}; // Move TS ORANGE up by 100px
      default:
        return {'x': 0, 'y': -100}; // Default offset
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// Simple Cemetery Map Painter
class SimpleCemeteryMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Background
    final backgroundPaint = Paint()
      ..color = Color(0xFFF8F9FA)
      ..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    // Main pathways
    final pathPaint = Paint()
      ..color = Color(0xFFE0E0E0)
      ..style = PaintingStyle.fill;
    
    final pathBorderPaint = Paint()
      ..color = Color(0xFFBDBDBD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Vertical pathway (center)
    final verticalPath = Rect.fromLTWH(size.width * 0.48, 0, size.width * 0.04, size.height);
    canvas.drawRect(verticalPath, pathPaint);
    canvas.drawRect(verticalPath, pathBorderPaint);
    
    // Horizontal pathway (center)
    final horizontalPath = Rect.fromLTWH(0, size.height * 0.48, size.width, size.height * 0.04);
    canvas.drawRect(horizontalPath, pathPaint);
    canvas.drawRect(horizontalPath, pathBorderPaint);

    // Draw cemetery sections
    _drawSections(canvas, size);
  }

  void _drawSections(Canvas canvas, Size size) {
    final sectionPaint = Paint()
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = Color(0xFF2E7D32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Left sections (Yellow/Orange)
    sectionPaint.color = Color(0xFFFFE082);
    for (int i = 0; i < 15; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.05,
        size.height * 0.1 + (i * size.height * 0.025),
        size.width * 0.4,
        size.height * 0.02,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, (i + 1).toString());
    }

    // Right sections (Green)
    sectionPaint.color = Color(0xFF81C784);
    for (int i = 0; i < 15; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.55,
        size.height * 0.1 + (i * size.height * 0.025),
        size.width * 0.4,
        size.height * 0.02,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, (i + 1).toString());
    }

    // Top sections (Blue)
    sectionPaint.color = Color(0xFF90CAF9);
    for (int i = 0; i < 8; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.1 + (i * size.width * 0.1),
        size.height * 0.05,
        size.width * 0.08,
        size.height * 0.4,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, (i + 1).toString());
    }

    // Bottom sections (Purple)
    sectionPaint.color = Color(0xFFCE93D8);
    for (int i = 0; i < 8; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.1 + (i * size.width * 0.1),
        size.height * 0.55,
        size.width * 0.08,
        size.height * 0.4,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, (i + 1).toString());
  }

    // Center area
    sectionPaint.color = Color(0xFFFFF3E0);
    final centerRect = Rect.fromLTWH(
      size.width * 0.48,
      size.height * 0.48,
      size.width * 0.04,
      size.height * 0.04,
    );
    canvas.drawRect(centerRect, sectionPaint);
    canvas.drawRect(centerRect, borderPaint);
    _drawSectionNumber(canvas, centerRect, 'C');
  }

  void _drawSectionNumber(Canvas canvas, Rect rect, String number) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: number,
        style: TextStyle(
          color: Color(0xFF1B5E20),
          fontSize: math.min(rect.width * 0.4, rect.height * 0.6).clamp(8.0, 14.0),
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout();
    
    final offset = Offset(
      rect.left + (rect.width - textPainter.width) / 2,
      rect.top + (rect.height - textPainter.height) / 2,
    );
    
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}