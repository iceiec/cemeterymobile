import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import '../left_street_navigation/left_street_start.dart';
import '../right_street_navigation/right_street_start.dart';
import '../top_navigation_street/top_street_start.dart';
import '../main_gate_navigation/main_gate_start.dart';
import 'deceased_database.dart';

export 'formnavigation_model.dart';

class ComprehensiveNavigationHub extends StatefulWidget {
  const ComprehensiveNavigationHub({Key? key}) : super(key: key);

  static String routeName = 'comprehensive-navigation-hub';
  static String routePath = '/comprehensive-navigation-hub';

  @override
  _ComprehensiveNavigationHubState createState() => _ComprehensiveNavigationHubState();
}

class _ComprehensiveNavigationHubState extends State<ComprehensiveNavigationHub>
    with TickerProviderStateMixin {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _deceasedNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  // Navigation state
  String? _selectedStreet;
  bool _showStreetView = false;
  
  // Google Street View-like 360 navigation
  bool _show360View = false;
  int _current360ImageIndex = 0;
  double _rotationAngle = 0.0;
  double _tiltAngle = 0.0;
  double _zoomLevel = 1.0;
  
  // Search functionality
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  Map<String, dynamic>? _selectedTomb;
  
  // 360 image data for each street
  final Map<String, List<String>> _street360Images = {
    'Right Street': [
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
    'Left Street': [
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
    'Top Street': [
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
    'Main Gate': [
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
  };
  
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  // Street options with enhanced information
  final List<Map<String, dynamic>> _streetOptions = [
    {
      'name': 'Right Street',
      'description': 'Navigate through the right side of the cemetery',
      'subtitle': 'Sections 14-27 • 15 panoramic views',
      'icon': Icons.turn_right,
      'color': Colors.blue,
      'route': '/right-street-start',
      'imageCount': 15,
      'sections': '14-27',
      'features': ['360° Views', 'Section Navigation', 'Street View'],
    },
    {
      'name': 'Left Street',
      'description': 'Navigate through the left side of the cemetery',
      'subtitle': 'Sections 1-13 • 13 panoramic views',
      'icon': Icons.turn_left,
      'color': Colors.green,
      'route': '/left-street-start',
      'imageCount': 13,
      'sections': '1-13',
      'features': ['360° Views', 'Section Navigation', 'Street View'],
    },
    {
      'name': 'Top Street',
      'description': 'Navigate through the top section of the cemetery',
      'subtitle': 'Sections 28-36 • 17 panoramic views',
      'icon': Icons.keyboard_arrow_up,
      'color': Colors.orange,
      'route': '/top-street-start',
      'imageCount': 17,
      'sections': '28-36',
      'features': ['360° Views', 'Section Navigation', 'Street View'],
    },
    {
      'name': 'Main Gate',
      'description': 'Start from the main entrance of the cemetery',
      'subtitle': 'Main entrance • 16 panoramic views',
      'icon': Icons.door_front_door,
      'color': Colors.red,
      'route': '/main-gate-start',
      'imageCount': 16,
      'sections': 'Main Hub',
      'features': ['Main Entrance', 'Street Selection', 'Central Navigation'],
    },
  ];

  // Cemetery overview information
  final Map<String, dynamic> _cemeteryInfo = {
    'totalSections': 36,
    'totalStreets': 4,
    'totalImages': 61,
    'features': [
      'Google Street View-like 360° Navigation',
      'Interactive Section Maps',
      'Deceased Search & Location',
      'Multi-Street Navigation',
      'Gesture Controls (Drag, Pinch, Double-tap)',
      'Responsive Design'
    ]
  };

  @override
  void initState() {
    super.initState();
    _model = FormnavigationModel();
    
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
    _deceasedNameController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _navigateToStreet(String route, String streetName) {
    if (_formKey.currentState!.validate()) {
      // Store the deceased name in the model
      _model.textController?.text = _deceasedNameController.text;
      
      // Navigate to the selected street
      switch (route) {
        case '/right-street-start':
          context.pushNamed(RightStreetStartWidget.routeName, 
            extra: {'deceasedName': _deceasedNameController.text});
          break;
        case '/left-street-start':
          context.pushNamed(LeftStreetStartWidget.routeName, 
            extra: {'deceasedName': _deceasedNameController.text});
          break;
        case '/top-street-start':
          context.pushNamed(TopStreetStartWidget.routeName, 
            extra: {'deceasedName': _deceasedNameController.text});
          break;
        case '/main-gate-start':
          context.pushNamed(MainGateStartWidget.routeName, 
            extra: {'deceasedName': _deceasedNameController.text});
          break;
      }
    }
  }

  void _showStreetPreview(String streetName) {
    setState(() {
      _selectedStreet = streetName;
      _showStreetView = true;
    });
  }

  void _closeStreetPreview() {
    setState(() {
      _showStreetView = false;
      _selectedStreet = null;
    });
  }
  
  // Google Street View-like 360 navigation methods
  void _open360View(String streetName) {
    setState(() {
      _selectedStreet = streetName;
      _show360View = true;
      _current360ImageIndex = 0;
      _rotationAngle = 0.0;
      _tiltAngle = 0.0;
      _zoomLevel = 1.0; // Start with screen-fit view to show full panoramic image
    });
  }
  
  void _close360View() {
    setState(() {
      _show360View = false;
      _selectedStreet = null;
    });
  }
  
  void _next360Image() {
    if (_selectedStreet != null) {
      final images = _street360Images[_selectedStreet]!;
      setState(() {
        _current360ImageIndex = (_current360ImageIndex + 1) % images.length;
      });
    }
  }
  
  void _previous360Image() {
    if (_selectedStreet != null) {
      final images = _street360Images[_selectedStreet]!;
      setState(() {
        _current360ImageIndex = (_current360ImageIndex - 1 + images.length) % images.length;
      });
    }
  }
  
  void _reset360View() {
    setState(() {
      _rotationAngle = 0.0;
      _tiltAngle = 0.0;
      _zoomLevel = 1.0; // Start with screen-fit view to show full panoramic image
    });
  }
  
  void _handle360Gesture(DragUpdateDetails details) {
    setState(() {
      // Horizontal drag for rotation (like turning head left/right)
      _rotationAngle += details.delta.dx * 0.01;
      
      // Vertical drag for tilt (like looking up/down)
      _tiltAngle += details.delta.dy * 0.01;
      _tiltAngle = _tiltAngle.clamp(-1.0, 1.0); // Limit tilt range
    });
  }
  
  void _handle360Scale(ScaleUpdateDetails details) {
    setState(() {
             _zoomLevel = (_zoomLevel * details.scale).clamp(0.5, 3.0); // Extended zoom range: zoom out to see more, zoom in for detail
    });
  }
  
  // Search functionality methods
  void _searchDeceased(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
        _selectedTomb = null;
      });
      return;
    }
    
    setState(() {
      _isSearching = true;
    });
    
    final results = DeceasedDatabase.searchDeceased(query);
    setState(() {
      _searchResults = results;
      _isSearching = false;
    });
  }
  
  void _selectTomb(Map<String, dynamic> tomb) {
    setState(() {
      _selectedTomb = tomb;
    });
    
    // Navigate to the appropriate street based on image file
    String streetName = DeceasedDatabase.getStreetFromImageFile(tomb['imageFile']);
    _open360View(streetName);
    
    // Set the current image index to the specific image for this deceased
    if (tomb['imageIndex'] != null) {
      setState(() {
        _current360ImageIndex = tomb['imageIndex'] - 1; // Convert to 0-based index
      });
    }
  }
  
  void _clearSearch() {
    setState(() {
      _searchResults = [];
      _isSearching = false;
      _selectedTomb = null;
    });
    _deceasedNameController.clear();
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Cemetery Navigation Hub',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'Lexend Deca',
              color: Colors.white,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 2,
          actions: [
            IconButton(
              icon: Icon(Icons.info_outline),
              onPressed: () => _showCemeteryInfo(),
              tooltip: 'Cemetery Information',
            ),
          ],
        ),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              // Main Content
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Section
                          _buildHeaderSection(),
                          SizedBox(height: 32),
                          
                          // Deceased Name Input
                          _buildDeceasedNameInput(),
                          SizedBox(height: 16),
                          
                          // Search Results
                          if (_searchResults.isNotEmpty || _isSearching)
                            _buildSearchResults(),
                          
                          SizedBox(height: 16),
                          
                          // Street Selection
                          _buildStreetSelectionSection(),
                          
                          // Cemetery Overview
                          Expanded(
                            child: _buildCemeteryOverview(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Street Preview Overlay
              if (_showStreetView)
                _buildStreetPreviewOverlay(),
              
              // 360 View Overlay
              if (_show360View)
                _build360ViewOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.location_on,
                size: 32,
                color: FlutterFlowTheme.of(context).primary,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Comprehensive Cemetery Navigation',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Lexend Deca',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Navigate through all cemetery sections with Google Street View-like 360° navigation',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Lexend Deca',
                      color: FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDeceasedNameInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter Deceased Information',
          style: FlutterFlowTheme.of(context).titleMedium.override(
            fontFamily: 'Lexend Deca',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12),
        TextFormField(
          controller: _deceasedNameController,
          onChanged: _searchDeceased,
          decoration: InputDecoration(
            labelText: 'Deceased Name',
            hintText: 'Enter the full name to search',
            prefixIcon: Icon(Icons.person_search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: FlutterFlowTheme.of(context).secondaryBackground,
            suffixIcon: _deceasedNameController.text.isNotEmpty
                ? IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: _clearSearch,
                  )
                : Icon(Icons.search),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter the deceased name';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSearchResults() {
    if (_isSearching) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: FlutterFlowTheme.of(context).primary.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).primary,
                ),
              ),
            ),
            SizedBox(width: 16),
            Text(
              'Searching for deceased...',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: FlutterFlowTheme.of(context).primary.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search_off,
              color: FlutterFlowTheme.of(context).secondaryText,
            ),
            SizedBox(width: 16),
            Text(
              'No results found for "${_deceasedNameController.text}"',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: FlutterFlowTheme.of(context).primary,
                ),
                SizedBox(width: 8),
                Text(
                  'Found ${_searchResults.length} result(s)',
                  style: FlutterFlowTheme.of(context).titleSmall.override(
                    fontFamily: 'Lexend Deca',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: _clearSearch,
                  child: Text('Clear'),
                ),
              ],
            ),
          ),
          Container(
            height: 200,
            child: ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final tomb = _searchResults[index];
                return _buildTombResultCard(tomb);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTombResultCard(Map<String, dynamic> tomb) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary.withOpacity(0.1),
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person,
            color: FlutterFlowTheme.of(context).primary,
            size: 20,
          ),
        ),
        title: Text(
          tomb['name'],
          style: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tomb['location'] ?? '',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                fontFamily: 'Lexend Deca',
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
            ),
            if ((tomb['birthDate']?.isNotEmpty ?? false) || (tomb['deathDate']?.isNotEmpty ?? false))
              Text(
                '${tomb['birthDate'] ?? ''} - ${tomb['deathDate'] ?? ''}',
                style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Lexend Deca',
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
              ),
            Text(
              'Image: ${tomb['imageFile'] ?? ''}',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                fontFamily: 'Lexend Deca',
                color: FlutterFlowTheme.of(context).secondaryText,
                fontSize: 10,
              ),
            ),
          ],
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: FlutterFlowTheme.of(context).secondaryText,
        ),
        onTap: () => _selectTomb(tomb),
      ),
    );
  }

  Widget _buildStreetSelectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Starting Street',
          style: FlutterFlowTheme.of(context).titleMedium.override(
            fontFamily: 'Lexend Deca',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Choose which street to begin navigation from:',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'Lexend Deca',
            color: FlutterFlowTheme.of(context).secondaryText,
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCemeteryOverview() {
    return Column(
      children: [
        // Street Options Grid
        Expanded(
          flex: 3,
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: _streetOptions.length,
            itemBuilder: (context, index) {
              final street = _streetOptions[index];
              return _buildStreetOptionCard(street, index);
            },
          ),
        ),
        
        SizedBox(height: 24),
        
        // Quick Stats
        _buildQuickStats(),
      ],
    );
  }

  Widget _buildStreetOptionCard(Map<String, dynamic> street, int index) {
    return GestureDetector(
      onTap: () => _navigateToStreet(street['route'], street['name']),
      onLongPress: () => _showStreetPreview(street['name']),
      child: Container(
        decoration: BoxDecoration(
          color: street['color'].withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: street['color'].withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: street['color'].withOpacity(0.1),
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
              // Icon and Color
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: street['color'].withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  street['icon'],
                  size: 32,
                  color: street['color'],
                ),
              ),
              SizedBox(height: 16),
              
              // Street Name
              Text(
                street['name'],
                style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Lexend Deca',
                  fontWeight: FontWeight.w600,
                  color: street['color'],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              
              // Subtitle
              Text(
                street['subtitle'],
                style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Lexend Deca',
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12),
              
              // Features
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: street['features'].map<Widget>((feature) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: street['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      feature,
                                             style: FlutterFlowTheme.of(context).bodySmall.override(
                         fontFamily: 'Lexend Deca',
                         fontSize: 10,
                         color: street['color'],
                       ),
                    ),
                  );
                }).toList(),
              ),
              
              SizedBox(height: 12),
              
              // Action Buttons Row
              Row(
                children: [
                  // View 360 Button
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _open360View(street['name']),
                      icon: Icon(Icons.view_in_ar, size: 16),
                      label: Text(
                        'View 360°',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Lexend Deca',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: street['color'].withOpacity(0.2),
                        foregroundColor: street['color'],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  // Navigate Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _navigateToStreet(street['route'], street['name']),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: street['color'],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                      ),
                      child: Text(
                        'Navigate',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Lexend Deca',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: FlutterFlowTheme.of(context).primary.withOpacity(0.1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total Sections', '${_cemeteryInfo['totalSections']}', Icons.map),
          _buildStatItem('Streets', '${_cemeteryInfo['totalStreets']}', Icons.streetview),
          _buildStatItem('Panoramic Views', '${_cemeteryInfo['totalImages']}', Icons.photo_camera),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: FlutterFlowTheme.of(context).primary,
          size: 24,
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: FlutterFlowTheme.of(context).titleLarge.override(
            fontFamily: 'Lexend Deca',
            fontWeight: FontWeight.bold,
            color: FlutterFlowTheme.of(context).primary,
          ),
        ),
        Text(
          label,
                   style: FlutterFlowTheme.of(context).bodySmall.override(
           fontFamily: 'Lexend Deca',
           color: FlutterFlowTheme.of(context).secondaryText,
         ),
        ),
      ],
    );
  }

  Widget _buildStreetPreviewOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: Center(
        child: Container(
          margin: EdgeInsets.all(32),
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$_selectedStreet Preview',
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                      fontFamily: 'Lexend Deca',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(
                    onPressed: _closeStreetPreview,
                    icon: Icon(Icons.close),
                  ),
                ],
              ),
              SizedBox(height: 20),
                             Text(
                 'This street provides comprehensive navigation through cemetery sections with Google Street View-like 360° navigation.',
                 style: FlutterFlowTheme.of(context).bodyMedium,
                 textAlign: TextAlign.center,
               ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _closeStreetPreview,
                    icon: Icon(Icons.close),
                    label: Text('Close'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      _closeStreetPreview();
                      // Navigate to the street
                      final street = _streetOptions.firstWhere(
                        (s) => s['name'] == _selectedStreet,
                      );
                      _navigateToStreet(street['route'], street['name']);
                    },
                    icon: Icon(Icons.navigation),
                    label: Text('Navigate Now'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FlutterFlowTheme.of(context).primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _build360ViewOverlay() {
    if (_selectedStreet == null) return Container();
    
    final images = _street360Images[_selectedStreet]!;
    final currentImage = images[_current360ImageIndex];
    
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            // Header with controls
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
                          '$_selectedStreet - 360° View',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (_selectedTomb != null)
                          Text(
                            '${_selectedTomb!['name']} - ${_selectedTomb!['location']}',
                            style: TextStyle(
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
                      ..setEntry(3, 2, 0.001) // Perspective
                      ..rotateY(_rotationAngle)
                      ..rotateX(_tiltAngle)
                      ..scale(_zoomLevel),
                    alignment: Alignment.center,
                    child: Transform.scale(
                      scale: 1.0, // Start with screen-fit view to show full panoramic image
                      child: Image.asset(
                        currentImage,
                        fit: BoxFit.contain, // Use contain to show full panoramic view
                        width: double.infinity,
                        height: double.infinity,
                      ),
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
                    onPressed: _previous360Image,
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
                      '${_current360ImageIndex + 1} / ${images.length}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _next360Image,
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
                style: TextStyle(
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

  void _showCemeteryInfo() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Cemetery Information'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Total Sections: ${_cemeteryInfo['totalSections']}'),
                Text('Total Streets: ${_cemeteryInfo['totalStreets']}'),
                Text('Total Panoramic Views: ${_cemeteryInfo['totalImages']}'),
                SizedBox(height: 16),
                Text('Features:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...(_cemeteryInfo['features'].map((feature) => 
                  Padding(
                    padding: EdgeInsets.only(left: 16, top: 4),
                    child: Text('• $feature'),
                  )
                )),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

// Note: Floating action button can be added to the main Scaffold if needed
