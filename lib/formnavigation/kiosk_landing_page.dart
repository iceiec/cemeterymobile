import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import 'updated_comprehensive_tomb_database.dart';

class KioskLandingPage extends StatefulWidget {
  const KioskLandingPage({Key? key}) : super(key: key);

  static String routeName = 'kiosk-landing-page';
  static String routePath = '/kiosk-landing-page';

  @override
  _KioskLandingPageState createState() => _KioskLandingPageState();
}

class _KioskLandingPageState extends State<KioskLandingPage>
    with TickerProviderStateMixin {
  
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  Map<String, dynamic>? _selectedTomb;
  bool _showPath = false;
  bool _isSearching = false;
  
  late AnimationController _pathAnimationController;
  late AnimationController _fadeAnimationController;
  late Animation<double> _pathAnimation;
  late Animation<double> _fadeAnimation;

  // Transform controller for map interactions
  final TransformationController _transformationController = TransformationController();

  @override
  void initState() {
    super.initState();
    _pathAnimationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _pathAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _pathAnimationController,
      curve: Curves.easeInOut,
    ));
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pathAnimationController.dispose();
    _fadeAnimationController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _searchTomb(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _selectedTomb = null;
        _showPath = false;
        _isSearching = false;
      });
      _pathAnimationController.reset();
      return;
    }

    setState(() {
      _isSearching = true;
    });

    // Simulate search delay for better UX
    await Future.delayed(Duration(milliseconds: 300));

    final results = UpdatedComprehensiveTombDatabase.searchTombs(query);
    setState(() {
      _searchResults = results;
      _selectedTomb = null;
      _showPath = false;
    });
    
    _fadeAnimationController.forward();
  }

  void _selectTomb(Map<String, dynamic> tomb) {
    setState(() {
      _selectedTomb = tomb;
      _showPath = true;
    });
    _pathAnimationController.forward();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _selectedTomb = null;
      _showPath = false;
      _isSearching = false;
    });
    _pathAnimationController.reset();
    _fadeAnimationController.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            // Modern Header
            _buildModernHeader(),
            
            // Search Section
            _buildSearchSection(),
            
            // Main Content
            Expanded(
              child: Row(
                children: [
                  // Map Area
                  Expanded(
                    flex: 3,
                    child: _buildMapArea(),
                  ),
                  
                  // Results Area
                  Expanded(
                    flex: 2,
                    child: _buildResultsArea(),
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
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo/Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.location_on,
              color: Colors.white,
              size: 28,
            ),
          ),
          
          SizedBox(width: 16),
          
          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cemetery Navigation Kiosk',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Find your loved ones with ease',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          
          // Clear Button
          if (_searchController.text.isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: IconButton(
                icon: Icon(Icons.refresh, color: Colors.white),
                onPressed: _clearSearch,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      margin: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search for a person',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B5E20),
            ),
          ),
          SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: _searchTomb,
              decoration: InputDecoration(
                hintText: 'Enter the name of the deceased...',
                hintStyle: GoogleFonts.inter(
                  color: Colors.grey[500],
                  fontSize: 16,
                ),
                prefixIcon: Container(
                  width: 24,
                  height: 24,
                  margin: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFF1B5E20),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.search,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                suffixIcon: _isSearching
                    ? Container(
                        width: 24,
                        height: 24,
                        margin: EdgeInsets.all(16),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                        ),
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              ),
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapArea() {
    return Container(
      margin: EdgeInsets.only(left: 24, right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Interactive map with real image
            InteractiveViewer(
              transformationController: _transformationController,
              minScale: 0.5,
              maxScale: 3.0,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: Stack(
                  children: [
                    // Real cemetery map image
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
                          painter: ModernCemeteryMapPainter(
                            selectedTomb: _selectedTomb,
                            showPath: _showPath,
                            pathAnimation: _pathAnimation.value,
                          ),
                        );
                      },
                    ),
                    
                    // Overlay markers and paths on the real map
                    if (_selectedTomb != null || _showPath)
                      CustomPaint(
                        painter: ModernCemeteryMapPainter(
                          selectedTomb: _selectedTomb,
                          showPath: _showPath,
                          pathAnimation: _pathAnimation.value,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            
            // Map overlay info
            if (_selectedTomb != null)
              Positioned(
                top: 20,
                left: 20,
                right: 20,
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedTomb!['name'] ?? 'Unknown',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _selectedTomb!['location'] ?? 'Unknown Location',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey[600],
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

  Widget _buildResultsArea() {
    return Container(
      margin: EdgeInsets.only(left: 12, right: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: Offset(0, 5),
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
              gradient: LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.list_alt,
                  color: Colors.white,
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Search Results',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Spacer(),
                if (_searchResults.isNotEmpty)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_searchResults.length} found',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: _buildSearchResultsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResultsList() {
    if (_searchController.text.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Color(0xFF1B5E20).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.search,
                  size: 40,
                  color: Color(0xFF1B5E20).withOpacity(0.6),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Welcome to Cemetery Navigation',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              Text(
                'Enter a name in the search box above to find your loved one\'s location',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (_searchResults.isEmpty && _isSearching == false) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 60,
                color: Colors.grey[400],
              ),
              SizedBox(height: 16),
              Text(
                'No results found',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Try searching with a different name',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _searchResults.length,
        itemBuilder: (context, index) {
          final tomb = _searchResults[index];
          final isSelected = _selectedTomb == tomb;
          
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFFE8F5E8) : Colors.grey[50],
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
                onTap: () => _selectTomb(tomb),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      // Avatar
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xFF1B5E20) : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.person,
                          color: isSelected ? Colors.white : Colors.grey[600],
                          size: 24,
                        ),
                      ),
                      
                      SizedBox(width: 16),
                      
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tomb['name'] ?? 'Unknown',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1B5E20),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4),
                            Text(
                              tomb['location'] ?? 'Unknown Location',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (tomb['birthDate'] != null || tomb['deathDate'] != null) ...[
                              SizedBox(height: 4),
                              Text(
                                '${tomb['birthDate'] ?? ''} - ${tomb['deathDate'] ?? ''}',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      
                      // Selection indicator
                      if (isSelected)
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Color(0xFF1B5E20),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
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
}

// Modern Cemetery Map Painter
class ModernCemeteryMapPainter extends CustomPainter {
  final Map<String, dynamic>? selectedTomb;
  final bool showPath;
  final double pathAnimation;

  ModernCemeteryMapPainter({
    this.selectedTomb,
    this.showPath = false,
    this.pathAnimation = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Background
    final backgroundPaint = Paint()
      ..color = Color(0xFFF8F9FA)
      ..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    // Draw main pathways (gray x-y axis)
    _drawPathways(canvas, size);
    
    // Draw cemetery sections
    _drawSections(canvas, size);
    
    // Draw selected tomb marker
    if (selectedTomb != null) {
      _drawSelectedTombMarker(canvas, size);
    }
    
    // Draw navigation path
    if (showPath && selectedTomb != null) {
      _drawNavigationPath(canvas, size);
    }
  }

  void _drawPathways(Canvas canvas, Size size) {
    final pathPaint = Paint()
      ..color = Color(0xFFE0E0E0)
      ..style = PaintingStyle.fill;
    
    final pathBorderPaint = Paint()
      ..color = Color(0xFFBDBDBD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Vertical pathway (Y-axis)
    final verticalPath = Rect.fromLTWH(size.width * 0.48, 0, size.width * 0.04, size.height);
    canvas.drawRect(verticalPath, pathPaint);
    canvas.drawRect(verticalPath, pathBorderPaint);
    
    // Horizontal pathway (X-axis)
    final horizontalPath = Rect.fromLTWH(0, size.height * 0.48, size.width, size.height * 0.04);
    canvas.drawRect(horizontalPath, pathPaint);
    canvas.drawRect(horizontalPath, pathBorderPaint);

    // Pathway labels
    _drawPathwayLabels(canvas, size);
  }

  void _drawPathwayLabels(Canvas canvas, Size size) {
    final textStyle = TextStyle(
      color: Color(0xFF757575),
      fontSize: size.width * 0.02,
      fontWeight: FontWeight.w600,
    );

    // Vertical pathway label
    final verticalTextPainter = TextPainter(
      text: TextSpan(text: 'MAIN PASSAGE', style: textStyle),
      textDirection: TextDirection.ltr,
    );
    verticalTextPainter.layout();
    verticalTextPainter.paint(canvas, Offset(
      size.width * 0.5 - verticalTextPainter.width / 2,
      size.height * 0.05,
    ));

    // Horizontal pathway label
    final horizontalTextPainter = TextPainter(
      text: TextSpan(text: 'CROSS PASSAGE', style: textStyle),
      textDirection: TextDirection.ltr,
    );
    horizontalTextPainter.layout();
    canvas.save();
    canvas.translate(size.width * 0.05, size.height * 0.5);
    canvas.rotate(-math.pi / 2);
    horizontalTextPainter.paint(canvas, Offset(0, -horizontalTextPainter.height / 2));
    canvas.restore();
  }

  void _drawSections(Canvas canvas, Size size) {
    final sectionPaint = Paint()
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = Color(0xFF2E7D32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Left sections (Yellow/Orange)
    sectionPaint.color = Color(0xFFFFE082);
    for (int i = 0; i < 12; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.05,
        size.height * 0.1 + (i * size.height * 0.03),
        size.width * 0.4,
        size.height * 0.025,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, 'LS ${i + 1}');
    }

    // Right sections (Green)
    sectionPaint.color = Color(0xFF81C784);
    for (int i = 0; i < 12; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.55,
        size.height * 0.1 + (i * size.height * 0.03),
        size.width * 0.4,
        size.height * 0.025,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, 'RS ${i + 1}');
    }

    // Top sections (Blue)
    sectionPaint.color = Color(0xFF90CAF9);
    for (int i = 0; i < 6; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.1 + (i * size.width * 0.12),
        size.height * 0.05,
        size.width * 0.1,
        size.height * 0.4,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, 'TS ${i + 1}');
    }

    // Bottom sections (Purple)
    sectionPaint.color = Color(0xFFCE93D8);
    for (int i = 0; i < 6; i++) {
      final rect = Rect.fromLTWH(
        size.width * 0.1 + (i * size.width * 0.12),
        size.height * 0.55,
        size.width * 0.1,
        size.height * 0.4,
      );
      canvas.drawRect(rect, sectionPaint);
      canvas.drawRect(rect, borderPaint);
      _drawSectionNumber(canvas, rect, 'BS ${i + 1}');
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
          fontSize: math.min(rect.width * 0.3, rect.height * 0.5).clamp(8.0, 12.0),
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

  void _drawSelectedTombMarker(Canvas canvas, Size size) {
    if (selectedTomb == null) return;
    
    // Get tomb position (simplified positioning)
    final position = _getTombPosition(selectedTomb!, size);
    
    // Pulsing effect
    final pulsePaint = Paint()
      ..color = Color(0xFFD32F2F).withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    final pulseRadius = 20 + (5 * math.sin(pathAnimation * math.pi * 4));
    canvas.drawCircle(position, pulseRadius, pulsePaint);
    
    // Main marker
    final markerPaint = Paint()
      ..color = Color(0xFFD32F2F)
      ..style = PaintingStyle.fill;
    
    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    
    canvas.drawCircle(position, 15, markerPaint);
    canvas.drawCircle(position, 15, borderPaint);
    
    // Marker icon
    final iconPainter = TextPainter(
      text: TextSpan(
        text: '📍',
        style: TextStyle(fontSize: 20),
      ),
      textDirection: TextDirection.ltr,
    );
    iconPainter.layout();
    iconPainter.paint(canvas, Offset(
      position.dx - iconPainter.width / 2,
      position.dy - iconPainter.height / 2,
    ));
  }

  void _drawNavigationPath(Canvas canvas, Size size) {
    if (selectedTomb == null) return;
    
    // Get start position (center of map)
    final startPosition = Offset(size.width * 0.5, size.height * 0.5);
    final endPosition = _getTombPosition(selectedTomb!, size);
    
    // Calculate current path position based on animation
    final currentEndX = startPosition.dx + (endPosition.dx - startPosition.dx) * pathAnimation;
    final currentEndY = startPosition.dy + (endPosition.dy - startPosition.dy) * pathAnimation;
    final currentEndPosition = Offset(currentEndX, currentEndY);
    
    // Draw path
    final pathPaint = Paint()
      ..color = Color(0xFF1B5E20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..strokeCap = StrokeCap.round;
    
    final path = Path();
    path.moveTo(startPosition.dx, startPosition.dy);
    
    // Create curved path
    final controlX = (startPosition.dx + currentEndPosition.dx) / 2;
    final controlY = (startPosition.dy + currentEndPosition.dy) / 2 - 50;
    
    path.quadraticBezierTo(controlX, controlY, currentEndPosition.dx, currentEndPosition.dy);
    
    canvas.drawPath(path, pathPaint);
    
    // Draw direction arrows along the path
    if (pathAnimation > 0.3) {
      _drawDirectionArrows(canvas, path, pathAnimation);
    }
  }

  void _drawDirectionArrows(Canvas canvas, Path path, double animation) {
    final arrowPaint = Paint()
      ..color = Color(0xFF1B5E20)
      ..style = PaintingStyle.fill;
    
    // Calculate arrow positions along the path
    final numArrows = 3;
    for (int i = 0; i < numArrows; i++) {
      final t = (i + 1) / (numArrows + 1) * animation;
      if (t > 0.1) {
        // Simplified arrow drawing
        final arrowSize = 8.0;
        final arrowPath = Path();
        arrowPath.moveTo(0, -arrowSize);
        arrowPath.lineTo(-arrowSize * 0.5, arrowSize * 0.5);
        arrowPath.lineTo(arrowSize * 0.5, arrowSize * 0.5);
        arrowPath.close();
        
        canvas.save();
        canvas.translate(200 + i * 50, 200 + i * 30); // Simplified positioning
        canvas.scale(1.0, 1.0);
        canvas.drawPath(arrowPath, arrowPaint);
        canvas.restore();
      }
    }
  }

  Offset _getTombPosition(Map<String, dynamic> tomb, Size size) {
    // Simplified positioning based on tomb data
    final section = tomb['section'] ?? 'MG1';
    final lot = tomb['lot'] ?? 1;
    
    // Map sections to positions
    switch (section) {
      case 'MG1':
        return Offset(size.width * 0.25, size.height * 0.2 + (lot % 5) * 60);
      case 'RG2':
        return Offset(size.width * 0.75, size.height * 0.2 + (lot % 5) * 60);
      case 'TS':
        return Offset(size.width * 0.2 + (lot % 4) * 80, size.height * 0.15);
      case 'LS':
        return Offset(size.width * 0.2 + (lot % 4) * 80, size.height * 0.8);
      default:
        return Offset(size.width * 0.5, size.height * 0.5);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
