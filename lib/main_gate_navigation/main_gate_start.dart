import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../formnavigation/formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';

export '../formnavigation/formnavigation_model.dart';

class MainGateStartWidget extends StatefulWidget {
  const MainGateStartWidget({Key? key}) : super(key: key);

  static String routeName = 'main-gate-start';
  static String routePath = '/main-gate-start';

  @override
  _MainGateStartWidgetState createState() => _MainGateStartWidgetState();
}

class _MainGateStartWidgetState extends State<MainGateStartWidget> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  String? _deceasedName;
  int _currentImageIndex = 0;
  double _zoom = 1.0;
  Offset _pan = Offset.zero;
  
  // Main Gate images (using the images from the Main Gate folder)
  final List<String> _mainGateImages = [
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
  ];

  @override
  void initState() {
    super.initState();
    _model = FormnavigationModel();
    
    // Get the deceased name from the route arguments
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null && args['deceasedName'] != null) {
        setState(() {
          _deceasedName = args['deceasedName'];
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _nextImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex + 1) % _mainGateImages.length;
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _previousImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex - 1 + _mainGateImages.length) % _mainGateImages.length;
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _resetView() {
    setState(() {
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _navigateToStreet(String streetName) {
    // Navigate to the appropriate street based on the selection
    switch (streetName) {
      case 'Right Street':
        context.pushNamed('right-street-start', extra: {'deceasedName': _deceasedName});
        break;
      case 'Left Street':
        context.pushNamed('left-street-start', extra: {'deceasedName': _deceasedName});
        break;
      case 'Top Street':
        context.pushNamed('top-street-start', extra: {'deceasedName': _deceasedName});
        break;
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Main Gate Navigation',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'Lexend Deca',
              color: Colors.white,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 2,
          actions: [
            if (_deceasedName != null)
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    'Searching: $_deceasedName',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Lexend Deca',
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
          ],
        ),
        body: SafeArea(
          top: true,
          child: Column(
            children: [
              // Image Viewer
              Expanded(
                flex: 3,
                child: Container(
                  margin: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: GestureDetector(
                      onScaleUpdate: (ScaleUpdateDetails details) {
                        setState(() {
                                                     _zoom = (_zoom * details.scale).clamp(0.5, 3.0); // Extended zoom range: zoom out to see more, zoom in for detail
                        });
                      },
                      onPanUpdate: (DragUpdateDetails details) {
                        setState(() {
                          _pan += details.delta;
                        });
                      },
                      onDoubleTap: _resetView,
                      child: Transform(
                        transform: Matrix4.identity()
                          ..translate(_pan.dx, _pan.dy)
                          ..scale(_zoom),
                        child: Image.asset(
                          _mainGateImages[_currentImageIndex],
                          fit: BoxFit.contain,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: _previousImage,
                      icon: Icon(Icons.arrow_back_ios),
                      tooltip: 'Previous Image',
                    ),
                    IconButton(
                      onPressed: _resetView,
                      icon: Icon(Icons.center_focus_strong),
                      tooltip: 'Reset View',
                    ),
                    IconButton(
                      onPressed: _nextImage,
                      icon: Icon(Icons.arrow_forward_ios),
                      tooltip: 'Next Image',
                    ),
                  ],
                ),
              ),
              
              // Street Selection - Made scrollable to prevent overflow
              Expanded(
                flex: 2,
                child: Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.3, // Limit height to prevent overflow
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Choose Your Starting Point:',
                          style: FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'Lexend Deca',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'From the main gate, select which street you would like to start navigating:',
                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Lexend Deca',
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                        ),
                        SizedBox(height: 24),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildStreetButton(
                              'Right Street',
                              'Navigate through the right side of the cemetery',
                              Icons.turn_right,
                              Colors.blue,
                            ),
                            SizedBox(height: 16),
                            _buildStreetButton(
                              'Left Street',
                              'Navigate through the left side of the cemetery',
                              Icons.turn_left,
                              Colors.green,
                            ),
                            SizedBox(height: 16),
                            _buildStreetButton(
                              'Top Street',
                              'Navigate through the top section of the cemetery',
                              Icons.keyboard_arrow_up,
                              Colors.orange,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStreetButton(String streetName, String description, IconData icon, Color color) {
    return Expanded(
      child: Container(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _navigateToStreet(streetName),
          style: ElevatedButton.styleFrom(
            backgroundColor: color.withOpacity(0.1),
            foregroundColor: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: color.withOpacity(0.3), width: 2),
            ),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 24, color: color),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      streetName,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                        fontFamily: 'Lexend Deca',
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      description,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                        fontFamily: 'Lexend Deca',
                        color: FlutterFlowTheme.of(context).secondaryText,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
