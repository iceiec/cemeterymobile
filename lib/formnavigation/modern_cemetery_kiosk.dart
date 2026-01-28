import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'updated_comprehensive_tomb_database.dart';

class ModernCemeteryKiosk extends StatefulWidget {
  const ModernCemeteryKiosk({Key? key}) : super(key: key);

  static String routeName = 'modern-cemetery-kiosk';
  static String routePath = '/modern-cemetery-kiosk';

  @override
  _ModernCemeteryKioskState createState() => _ModernCemeteryKioskState();
}

class _ModernCemeteryKioskState extends State<ModernCemeteryKiosk>
    with TickerProviderStateMixin {
  
  final TextEditingController _searchController = TextEditingController();
  String _selectedStartingPoint = 'Main Gate';
  List<Map<String, dynamic>> _searchResults = [];
  Map<String, dynamic>? _selectedTomb;
  
  late AnimationController _pathAnimationController;
  late Animation<double> _pathAnimation;

  // Zoom and pan controls
  double _zoomLevel = 1.0;
  bool _showZoomControls = true;
  
  // Transform controller for map interactions
  final TransformationController _transformationController = TransformationController();

  // Starting points - Modernized positions
  final List<Map<String, dynamic>> _startingPoints = [
    {
      'name': 'Main Gate',
      'description': 'J. Buizon St. entrance',
      'color': Color(0xFF2563EB),
      'position': {'x': 0.5, 'y': 0.95},
    },
    {
      'name': 'Left Street',
      'description': 'Left side entrance',
      'color': Color(0xFF059669),
      'position': {'x': 0.15, 'y': 0.5},
    },
    {
      'name': 'Right Street',
      'description': 'Right side entrance',
      'color': Color(0xFFDC2626),
      'position': {'x': 0.85, 'y': 0.5},
    },
    {
      'name': 'Top Street',
      'description': 'Lopez Jaena St. entrance',
      'color': Color(0xFF7C3AED),
      'position': {'x': 0.5, 'y': 0.05},
    },
    {
      'name': 'Center',
      'description': 'Cemetery center point',
      'color': Color(0xFFEA580C),
      'position': {'x': 0.5, 'y': 0.5},
    },
  ];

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
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pathAnimationController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _searchTomb(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    final results = await UpdatedComprehensiveTombDatabase.searchTombs(query);
    setState(() {
      _searchResults = results;
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _selectedTomb = null;
    });
  }

  void _selectTomb(Map<String, dynamic> tomb) {
    setState(() {
      _selectedTomb = tomb;
    });
    _pathAnimationController.forward();
  }

  void _startNavigation() {
    setState(() {
      // Navigation started
    });
    _pathAnimationController.forward();
  }

  void _zoomIn() {
    setState(() {
      _zoomLevel = (_zoomLevel * 1.2).clamp(0.5, 3.0);
    });
    _transformationController.value = Matrix4.identity()..scale(_zoomLevel);
  }

  void _zoomOut() {
    setState(() {
      _zoomLevel = (_zoomLevel / 1.2).clamp(0.5, 3.0);
    });
    _transformationController.value = Matrix4.identity()..scale(_zoomLevel);
  }

  void _resetZoom() {
    setState(() {
      _zoomLevel = 1.0;
    });
    _transformationController.value = Matrix4.identity();
  }

  Map<String, dynamic> _getTombPosition(Map<String, dynamic> tomb) {
    // Enhanced positioning logic for better accuracy
    final location = tomb['location'] as String;
    final parts = location.split(' ');
    
    if (parts.length >= 3) {
      final section = int.tryParse(parts[1]) ?? 1;
      final lot = int.tryParse(parts[3]) ?? 1;
      
      // Calculate position based on section and lot
      double x = 0.2 + (section % 6) * 0.1;
      double y = 0.1 + (lot % 8) * 0.1;
      
      return {'x': x, 'y': y};
    }
    
    return {'x': 0.5, 'y': 0.5};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // Modern Header
            _buildModernHeader(),
            
            // Main Content
            Expanded(
              child: Row(
                children: [
                  // Map Section
                  Expanded(
                    flex: 3,
                    child: _buildModernMap(),
                  ),
                  
                  // Control Panel
                  Expanded(
                    flex: 2,
                    child: _buildModernControlPanel(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHeader() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Title
          Text(
            'Cemetery Navigation System',
            style: GoogleFonts.interTight(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E293B),
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Find and navigate to specific locations',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
          SizedBox(height: 24),
          
          // Search Bar
          _buildModernSearchBar(),
          SizedBox(height: 20),
          
          // Starting Points
          _buildModernStartingPoints(),
        ],
      ),
    );
  }

  Widget _buildModernSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE2E8F0), width: 1),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _searchTomb,
        style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: 'Search for a person\'s name or location...',
          hintStyle: GoogleFonts.inter(
            color: Color(0xFF94A3B8),
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Color(0xFF3B82F6),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? GestureDetector(
                  onTap: _clearSearch,
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Color(0xFF94A3B8),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        ),
      ),
    );
  }

  Widget _buildModernStartingPoints() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Starting Point',
          style: GoogleFonts.interTight(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _startingPoints.map((point) {
              final isSelected = _selectedStartingPoint == point['name'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStartingPoint = point['name'];
                  });
                  if (_selectedTomb != null) {
                    _pathAnimationController.forward();
                  }
                },
                child: Container(
                  margin: EdgeInsets.only(right: 12),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  decoration: BoxDecoration(
                    color: isSelected ? point['color'] : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? point['color'] : Color(0xFFE2E8F0),
                      width: 2,
                    ),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: (point['color'] as Color).withOpacity(0.25),
                        blurRadius: 16,
                        offset: Offset(0, 6),
                      ),
                    ] : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    point['name'],
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : point['color'],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildModernMap() {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Map Content
            InteractiveViewer(
              transformationController: _transformationController,
              minScale: 0.5,
              maxScale: 3.0,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return CustomPaint(
                    size: Size(constraints.maxWidth, constraints.maxHeight),
                    painter: ModernCemeteryMapPainter(),
                    child: Stack(
                      children: [
                        // Starting Point Markers
                        ..._buildModernStartingPointMarkers(
                          constraints.maxWidth,
                          constraints.maxHeight,
                        ),
                        
                        // Tomb Marker
                        _buildModernTombMarker(
                          constraints.maxWidth,
                          constraints.maxHeight,
                        ),
                        
                        // Path
                        _buildModernPath(
                          constraints.maxWidth,
                          constraints.maxHeight,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Zoom Controls
            if (_showZoomControls) _buildModernZoomControls(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildModernStartingPointMarkers(double mapWidth, double mapHeight) {
    return _startingPoints.map((point) {
      final isSelected = _selectedStartingPoint == point['name'];
      final position = point['position'];
      
      return Positioned(
        left: (position['x'] as double) * mapWidth - 24,
        top: (position['y'] as double) * mapHeight - 24,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isSelected ? point['color'] : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: point['color'],
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: (point['color'] as Color).withOpacity(0.4),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  Widget _buildModernTombMarker(double mapWidth, double mapHeight) {
    if (_selectedTomb == null) return Container();
    
    final position = _getTombPosition(_selectedTomb!);
    
    return Positioned(
      left: (position['x'] as double) * mapWidth - 24,
      top: (position['y'] as double) * mapHeight - 24,
      child: AnimatedBuilder(
        animation: _pathAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: 1.0 + (0.15 * math.sin(_pathAnimation.value * math.pi * 3)),
            child: Stack(
              children: [
                // Pulsing effect
                AnimatedContainer(
                  duration: Duration(milliseconds: 1000),
                  width: 48 + (12 * math.sin(_pathAnimation.value * math.pi * 2)),
                  height: 48 + (12 * math.sin(_pathAnimation.value * math.pi * 2)),
                  decoration: BoxDecoration(
                    color: Color(0xFFEF4444).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                // Main marker
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Color(0xFFEF4444),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernPath(double mapWidth, double mapHeight) {
    if (_selectedTomb == null) return Container();
    
    final startPoint = _startingPoints.firstWhere(
      (point) => point['name'] == _selectedStartingPoint,
    );
    final startPos = startPoint['position'];
    final tombPos = _getTombPosition(_selectedTomb!);
    
    return CustomPaint(
      size: Size(mapWidth, mapHeight),
      painter: ModernDottedPathPainter(
        startX: (startPos['x'] as double) * mapWidth,
        startY: (startPos['y'] as double) * mapHeight,
        endX: (tombPos['x'] as double) * mapWidth,
        endY: (tombPos['y'] as double) * mapHeight,
        animation: _pathAnimation,
        color: Color(0xFF3B82F6),
      ),
    );
  }

  Widget _buildModernZoomControls() {
    return Positioned(
      top: 24,
      right: 24,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _zoomIn,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xFF3B82F6),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 1,
                  color: Color(0xFFE2E8F0),
                ),
                GestureDetector(
                  onTap: _zoomOut,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xFF3B82F6),
                    ),
                  ),
                ),
                Container(
                  height: 1,
                  color: Color(0xFFE2E8F0),
                ),
                GestureDetector(
                  onTap: _resetZoom,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xFF3B82F6),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${(_zoomLevel * 100).toInt()}%',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernControlPanel() {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 20, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Color(0xFF3B82F6),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(width: 16),
                Text(
                  _selectedTomb != null ? 'Selected Location' : 'Search Results',
                  style: GoogleFonts.interTight(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: _selectedTomb != null ? _buildModernSelectedTombInfo() : _buildModernSearchResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildModernSearchResults() {
    if (_searchResults.isEmpty) {
      return Container(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  _searchController.text.isEmpty
                      ? 'Enter a name to search'
                      : 'No results found',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (_searchController.text.isEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Text(
                      'Type in the search box above to find a person',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                if (_searchController.text.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Text(
                      'Try searching with a different name or check spelling',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(maxHeight: 400),
      child: ListView.builder(
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final tomb = _searchResults[index];
          final isSelected = _selectedTomb == tomb;
          
          return Container(
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFFEFF6FF) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? Color(0xFF3B82F6) : Color(0xFFE2E8F0),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _selectTomb(tomb),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Row(
                    children: [
                      // Avatar
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xFF3B82F6) : Color(0xFF059669),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      SizedBox(width: 20),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tomb['name'],
                              style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E293B),
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 8),
                            Text(
                              tomb['location'],
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (tomb['birthDate'].isNotEmpty || tomb['deathDate'].isNotEmpty)
                              Padding(
                                padding: EdgeInsets.only(top: 8),
                                child: Text(
                                  '${tomb['birthDate']} - ${tomb['deathDate']}',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Color(0xFF94A3B8),
                                    fontWeight: FontWeight.w400,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ),
                      // Selection indicator
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xFF3B82F6) : Color(0xFFE2E8F0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white : Color(0xFF94A3B8),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernSelectedTombInfo() {
    if (_selectedTomb == null) return Container();
    
    return Container(
      padding: EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Person name
            Text(
              _selectedTomb!['name'],
              style: GoogleFonts.interTight(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1E293B),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 20),
            
            // Dates
            if (_selectedTomb!['birthDate'].isNotEmpty || _selectedTomb!['deathDate'].isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${_selectedTomb!['birthDate']} - ${_selectedTomb!['deathDate']}',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    color: Color(0xFF3B82F6),
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            
            SizedBox(height: 20),
            
            // Location details
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Color(0xFFE2E8F0),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Color(0xFF3B82F6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'Location Details',
                        style: GoogleFonts.interTight(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    _selectedTomb!['location'],
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    _getLocationDescription(_selectedTomb!),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Color(0xFF059669),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'From: $_selectedStartingPoint',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: Color(0xFF059669),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 32),
            
            // Navigate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _startNavigation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                  elevation: 8,
                  shadowColor: Color(0xFF3B82F6).withOpacity(0.3),
                  padding: EdgeInsets.symmetric(vertical: 24, horizontal: 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'NAVIGATE TO LOCATION',
                      style: GoogleFonts.interTight(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getLocationDescription(Map<String, dynamic> tomb) {
    final location = tomb['location'] as String;
    final parts = location.split(' ');
    
    if (parts.length >= 3) {
      final section = int.tryParse(parts[1]) ?? 1;
      final lot = int.tryParse(parts[3]) ?? 1;
      final side = parts[2].toLowerCase();
      
      return 'Section $section - $side side, Lot $lot (Cemetery area)';
    }
    
    return 'Cemetery location';
  }
}

// Modern Custom Painters
class ModernCemeteryMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final borderPaint = Paint()
      ..color = Color(0xFFE2E8F0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw cemetery sections
    final sections = [
      Rect.fromLTWH(0.1 * size.width, 0.1 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.3 * size.width, 0.1 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.5 * size.width, 0.1 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.7 * size.width, 0.1 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.1 * size.width, 0.4 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.3 * size.width, 0.4 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.5 * size.width, 0.4 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.7 * size.width, 0.4 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.1 * size.width, 0.7 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.3 * size.width, 0.7 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.5 * size.width, 0.7 * size.height, 0.15 * size.width, 0.2 * size.height),
      Rect.fromLTWH(0.7 * size.width, 0.7 * size.height, 0.15 * size.width, 0.2 * size.height),
    ];

    for (int i = 0; i < sections.length; i++) {
      final section = sections[i];
      final sectionPaint = Paint()
        ..color = Color(0xFFF8FAFC)
        ..style = PaintingStyle.fill;

      canvas.drawRect(section, sectionPaint);
      canvas.drawRect(section, borderPaint);
    }

    // Draw main pathways
    final pathwayPaint = Paint()
      ..color = Color(0xFFE2E8F0)
      ..style = PaintingStyle.fill;

    // Vertical pathway
    canvas.drawRect(
      Rect.fromLTWH(0.45 * size.width, 0.0, 0.1 * size.width, size.height),
      pathwayPaint,
    );

    // Horizontal pathway
    canvas.drawRect(
      Rect.fromLTWH(0.0, 0.45 * size.height, size.width, 0.1 * size.height),
      pathwayPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ModernDottedPathPainter extends CustomPainter {
  final double startX;
  final double startY;
  final double endX;
  final double endY;
  final Animation<double> animation;
  final Color color;

  ModernDottedPathPainter({
    required this.startX,
    required this.startY,
    required this.endX,
    required this.endY,
    required this.animation,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(startX, startY);
    path.lineTo(endX, endY);

    // Create dotted effect
    final dashLength = 8.0;
    final dashSpace = 4.0;
    final pathLength = (endX - startX).abs() + (endY - startY).abs();
    final dashCount = (pathLength / (dashLength + dashSpace)).floor();

    for (int i = 0; i < dashCount; i++) {
      final start = i * (dashLength + dashSpace) / pathLength;
      final end = (i * (dashLength + dashSpace) + dashLength) / pathLength;
      
      if (start <= animation.value && end <= animation.value) {
        final startXPos = startX + (endX - startX) * start;
        final startYPos = startY + (endY - startY) * start;
        final endXPos = startX + (endX - startX) * end;
        final endYPos = startY + (endY - startY) * end;
        
        canvas.drawLine(
          Offset(startXPos, startYPos),
          Offset(endXPos, endYPos),
          paint,
        );
      }
    }

    // Draw arrow at the end
    if (animation.value > 0.8) {
      final arrowPaint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      final angle = math.atan2(endY - startY, endX - startX);
      final arrowLength = 12.0;
      final arrowAngle = math.pi / 6;

      final arrowX1 = endX - arrowLength * math.cos(angle - arrowAngle);
      final arrowY1 = endY - arrowLength * math.sin(angle - arrowAngle);
      final arrowX2 = endX - arrowLength * math.cos(angle + arrowAngle);
      final arrowY2 = endY - arrowLength * math.sin(angle + arrowAngle);

      final arrowPath = Path();
      arrowPath.moveTo(endX, endY);
      arrowPath.lineTo(arrowX1, arrowY1);
      arrowPath.lineTo(arrowX2, arrowY2);
      arrowPath.close();

      canvas.drawPath(arrowPath, arrowPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
