import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'deceased_database.dart';

class Modern360Navigation extends StatefulWidget {
  const Modern360Navigation({Key? key}) : super(key: key);

  static const String routeName = 'modern-360-navigation';
  static const String routePath = '/modern-360-navigation';

  @override
  _Modern360NavigationState createState() => _Modern360NavigationState();
}

class _Modern360NavigationState extends State<Modern360Navigation>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  // Search state
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  Map<String, dynamic>? _selectedDeceased;
  
  // 360 View state
  bool _show360View = false;
  int _currentImageIndex = 0;
  double _rotationAngle = 0.0;
  double _tiltAngle = 0.0;
  double _zoomLevel = 1.0;
  String? _currentStreet;
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  // Street configurations
  final Map<String, Map<String, dynamic>> _streetConfigs = {
    'Main Gate': {
      'images': [
        'assets/images/Main_Gate/BSS-IMG-1.jpg',
        'assets/images/Main_Gate/BSS-IMG-2.jpg',
        'assets/images/Main_Gate/BSS-IMG-3.jpg',
        'assets/images/Main_Gate/BSS-IMG-4.jpg',
        'assets/images/Main_Gate/BSS-IMG-5.jpg',
        'assets/images/Main_Gate/BSS-IMG-6.jpg',
        'assets/images/Main_Gate/BSS-IMG-7.jpg',
        'assets/images/Main_Gate/BSS-IMG-8.jpg',
        'assets/images/Main_Gate/BSS-IMG-9.jpg',
        'assets/images/Main_Gate/BSS-IMG-10.jpg',
        'assets/images/Main_Gate/BSS-IMG-11.jpg',
        'assets/images/Main_Gate/BSS-IMG-12.jpg',
        'assets/images/Main_Gate/BSS-IMG-13.jpg',
        'assets/images/Main_Gate/BSS-IMG-14.jpg',
        'assets/images/Main_Gate/BSS-IMG-15.jpg',
        'assets/images/Main_Gate/BSS-IMG-16.jpg',
      ],
      'color': Color(0xFFE53E3E),
      'icon': Icons.door_front_door,
    },
    'Left Street': {
      'images': [
        'assets/images/Left_Street/LS-IMG-1.insp',
        'assets/images/Left_Street/LS-IMG-2.insp',
        'assets/images/Left_Street/LS-IMG-3.insp',
        'assets/images/Left_Street/LS-IMG-4.insp',
        'assets/images/Left_Street/LS-IMG-5.insp',
        'assets/images/Left_Street/LS-IMG-6.insp',
        'assets/images/Left_Street/LS-IMG-7.insp',
        'assets/images/Left_Street/LS-IMG-8.insp',
        'assets/images/Left_Street/LS-IMG-9.insp',
        'assets/images/Left_Street/LS-IMG-10.insp',
        'assets/images/Left_Street/LS-IMG-11.insp',
        'assets/images/Left_Street/LS-IMG-12.insp',
        'assets/images/Left_Street/LS-IMG-13.insp',
      ],
      'color': Color(0xFF38A169),
      'icon': Icons.turn_left,
    },
    'Right Street': {
      'images': [
        'assets/images/Right_Street/RS-IMG-1.jpg',
        'assets/images/Right_Street/RS-IMG-2.jpg',
        'assets/images/Right_Street/RS-IMG-3.jpg',
        'assets/images/Right_Street/RS-IMG-4.jpg',
        'assets/images/Right_Street/RS-IMG-5.jpg',
        'assets/images/Right_Street/RS-IMG-6.jpg',
        'assets/images/Right_Street/RS-IMG-7.jpg',
        'assets/images/Right_Street/RS-IMG-8.jpg',
        'assets/images/Right_Street/RS-IMG-9.jpg',
        'assets/images/Right_Street/RS-IMG-10.jpg',
        'assets/images/Right_Street/RS-IMG-11.jpg',
        'assets/images/Right_Street/RS-IMG-12.jpg',
        'assets/images/Right_Street/RS-IMG-13.jpg',
        'assets/images/Right_Street/RS-IMG-14.jpg',
        'assets/images/Right_Street/RS-IMG-15.jpg',
      ],
      'color': Color(0xFF3182CE),
      'icon': Icons.turn_right,
    },
    'Top Street': {
      'images': [
        'assets/images/Top_Street/TS-IMG-1.insp',
        'assets/images/Top_Street/TS-IMG-2.insp',
        'assets/images/Top_Street/TS-IMG-3.insp',
        'assets/images/Top_Street/TS-IMG-4.insp',
        'assets/images/Top_Street/TS-IMG-5.insp',
        'assets/images/Top_Street/TS-IMG-6.insp',
        'assets/images/Top_Street/TS-IMG-7.insp',
        'assets/images/Top_Street/TS-IMG-8.insp',
        'assets/images/Top_Street/TS-IMG-9.insp',
        'assets/images/Top_Street/TS-IMG-10.insp',
        'assets/images/Top_Street/TS-IMG-11.insp',
        'assets/images/Top_Street/TS-IMG-12.insp',
        'assets/images/Top_Street/TS-IMG-13.insp',
        'assets/images/Top_Street/TS-IMG-14.insp',
        'assets/images/Top_Street/TS-IMG-15.insp',
        'assets/images/Top_Street/TS-IMG-16.insp',
        'assets/images/Top_Street/TS-IMG-17.insp',
      ],
      'color': Color(0xFFD69E2E),
      'icon': Icons.keyboard_arrow_up,
    },
  };

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controllers
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _searchDeceased(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
        _selectedDeceased = null;
      });
      return;
    }
    
    setState(() {
      _isSearching = true;
    });
    
    // Simulate search delay for better UX
    Future.delayed(Duration(milliseconds: 300), () {
      final results = DeceasedDatabase.searchDeceased(query);
      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    });
  }

  void _selectDeceased(Map<String, dynamic> deceased) {
    setState(() {
      _selectedDeceased = deceased;
    });
    
    // Navigate to the appropriate street based on image file
    String streetName = DeceasedDatabase.getStreetFromImageFile(deceased['imageFile']);
    _open360View(streetName, deceased);
  }

  void _open360View(String streetName, Map<String, dynamic>? deceased) {
    setState(() {
      _currentStreet = streetName;
      _show360View = true;
      _rotationAngle = 0.0;
      _tiltAngle = 0.0;
      _zoomLevel = 1.0;
      
      // Set the current image index to the specific image for this deceased
      if (deceased != null && deceased['imageIndex'] != null) {
        _currentImageIndex = deceased['imageIndex'] - 1; // Convert to 0-based index
      } else {
        _currentImageIndex = 0;
      }
    });
  }

  void _close360View() {
    setState(() {
      _show360View = false;
      _currentStreet = null;
      _selectedDeceased = null;
    });
  }

  void _nextImage() {
    if (_currentStreet != null) {
      final images = _streetConfigs[_currentStreet!]!['images'] as List<String>;
      setState(() {
        _currentImageIndex = (_currentImageIndex + 1) % images.length;
      });
    }
  }

  void _previousImage() {
    if (_currentStreet != null) {
      final images = _streetConfigs[_currentStreet!]!['images'] as List<String>;
      setState(() {
        _currentImageIndex = (_currentImageIndex - 1 + images.length) % images.length;
      });
    }
  }

  void _reset360View() {
    setState(() {
      _rotationAngle = 0.0;
      _tiltAngle = 0.0;
      _zoomLevel = 1.0;
    });
  }

  void _handle360Gesture(DragUpdateDetails details) {
    setState(() {
      _rotationAngle += details.delta.dx * 0.01;
      _tiltAngle += details.delta.dy * 0.01;
      _tiltAngle = _tiltAngle.clamp(-1.0, 1.0);
    });
  }

  void _handle360Scale(ScaleUpdateDetails details) {
    setState(() {
      _zoomLevel = (_zoomLevel * details.scale).clamp(0.5, 3.0);
    });
  }

  void _clearSearch() {
    setState(() {
      _searchResults = [];
      _isSearching = false;
      _selectedDeceased = null;
    });
    _searchController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Color(0xFF1A202C)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            '360° Cemetery Navigation',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A202C),
            ),
          ),
          centerTitle: true,
        ),
        body: Stack(
          children: [
            // Main Content
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Section
                        _buildHeaderSection(),
                        SizedBox(height: 32),
                        
                        // Search Section
                        _buildSearchSection(),
                        SizedBox(height: 24),
                        
                        // Search Results
                        if (_searchResults.isNotEmpty || _isSearching)
                          _buildSearchResults(),
                        
                        SizedBox(height: 32),
                        
                        // Street Selection
                        _buildStreetSelection(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            // 360 View Overlay
            if (_show360View)
              _build360ViewOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF667EEA),
            Color(0xFF764BA2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF667EEA).withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Baliwag City Cemetery',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Honoring memories with serene resting places',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'Search for a deceased person to navigate directly to their location in our 360° cemetery view.',
            style: GoogleFonts.inter(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Search Deceased',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A202C),
          ),
        ),
        SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF1A202C).withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: TextFormField(
            controller: _searchController,
            onChanged: _searchDeceased,
            decoration: InputDecoration(
              hintText: 'Enter deceased person\'s name...',
              hintStyle: GoogleFonts.inter(
                color: Color(0xFF718096),
                fontSize: 16,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: Color(0xFF667EEA),
                size: 24,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.clear, color: Color(0xFF718096)),
                      onPressed: _clearSearch,
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
            style: GoogleFonts.inter(
              fontSize: 16,
              color: Color(0xFF1A202C),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults() {
    if (_isSearching) {
      return Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF1A202C).withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF667EEA)),
              ),
            ),
            SizedBox(width: 16),
            Text(
              'Searching for deceased...',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Color(0xFF718096),
              ),
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF1A202C).withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_off,
              color: Color(0xFF718096),
              size: 24,
            ),
            SizedBox(width: 16),
            Text(
              'No results found for "${_searchController.text}"',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Color(0xFF718096),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF1A202C).withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: Color(0xFF667EEA),
                  size: 24,
                ),
                SizedBox(width: 12),
                Text(
                  'Found ${_searchResults.length} result(s)',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A202C),
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: _clearSearch,
                  child: Text(
                    'Clear',
                    style: GoogleFonts.inter(
                      color: Color(0xFF667EEA),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 300,
            child: ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final deceased = _searchResults[index];
                return _buildDeceasedCard(deceased);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeceasedCard(Map<String, dynamic> deceased) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFF667EEA).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.person,
            color: Color(0xFF667EEA),
            size: 24,
          ),
        ),
        title: Text(
          deceased['name'],
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A202C),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(
              deceased['location'] ?? '',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Color(0xFF718096),
              ),
            ),
            if ((deceased['birthDate']?.isNotEmpty ?? false) || (deceased['deathDate']?.isNotEmpty ?? false))
              Text(
                '${deceased['birthDate'] ?? ''} - ${deceased['deathDate'] ?? ''}',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Color(0xFF718096),
                ),
              ),
          ],
        ),
        trailing: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xFF667EEA),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.arrow_forward,
            color: Colors.white,
            size: 16,
          ),
        ),
        onTap: () => _selectDeceased(deceased),
      ),
    );
  }

  Widget _buildStreetSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Or Select a Street to Explore',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A202C),
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Choose a street to begin your 360° cemetery exploration:',
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Color(0xFF718096),
          ),
        ),
        SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemCount: _streetConfigs.length,
          itemBuilder: (context, index) {
            final streetName = _streetConfigs.keys.elementAt(index);
            final config = _streetConfigs[streetName]!;
            return _buildStreetCard(streetName, config);
          },
        ),
      ],
    );
  }

  Widget _buildStreetCard(String streetName, Map<String, dynamic> config) {
    final color = config['color'] as Color;
    final icon = config['icon'] as IconData;
    final images = config['images'] as List<String>;
    
    return GestureDetector(
      onTap: () => _open360View(streetName, null),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              SizedBox(height: 16),
              Text(
                streetName,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                '${images.length} panoramic views',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Color(0xFF718096),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _build360ViewOverlay() {
    if (_currentStreet == null) return Container();
    
    final config = _streetConfigs[_currentStreet!]!;
    final images = config['images'] as List<String>;
    final currentImage = images[_currentImageIndex];
    
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.black87,
              child: Row(
                children: [
                  IconButton(
                    onPressed: _close360View,
                    icon: Icon(Icons.close, color: Colors.white),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$_currentStreet - 360° View',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (_selectedDeceased != null)
                          Text(
                            '${_selectedDeceased!['name']} - ${_selectedDeceased!['location']}',
                            style: GoogleFonts.inter(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _reset360View,
                    icon: Icon(Icons.center_focus_strong, color: Colors.white),
                    tooltip: 'Reset View',
                  ),
                ],
              ),
            ),
            
            // 360 Image Viewer
            Expanded(
              child: GestureDetector(
                onPanUpdate: _handle360Gesture,
                onScaleUpdate: _handle360Scale,
                onDoubleTap: _reset360View,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Transform(
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(_rotationAngle)
                      ..rotateX(_tiltAngle)
                      ..scale(_zoomLevel),
                    alignment: Alignment.center,
                    child: Image.asset(
                      currentImage,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
              ),
            ),
            
            // Navigation Controls
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.black87,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: _previousImage,
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                    tooltip: 'Previous Location',
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentImageIndex + 1} / ${images.length}',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _nextImage,
                    icon: Icon(Icons.arrow_forward_ios, color: Colors.white),
                    tooltip: 'Next Location',
                  ),
                ],
              ),
            ),
            
            // Instructions
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.black87,
              child: Text(
                'Drag to look around • Pinch to zoom • Double-tap to reset',
                style: GoogleFonts.inter(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
