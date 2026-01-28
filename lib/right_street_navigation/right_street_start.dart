import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../formnavigation/formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import 'nav14/nav14_widget.dart';
import 'nav15/nav15_widget.dart';
import 'nav16/nav16_widget.dart';
import 'nav17/nav17_widget.dart';
import 'nav18/nav18_widget.dart';
import 'nav19/nav19_widget.dart';
import 'nav20/nav20_widget.dart';
import 'nav21/nav21_widget.dart';
import 'nav22/nav22_widget.dart';
import 'nav23/nav23_widget.dart';
import 'nav24/nav24_widget.dart';
import 'nav25/nav25_widget.dart';
import 'nav26/nav26_widget.dart';
import 'nav27/nav27_widget.dart';

export '../formnavigation/formnavigation_model.dart';

class RightStreetStartWidget extends StatefulWidget {
  const RightStreetStartWidget({Key? key}) : super(key: key);

  static String routeName = 'right-street-start';
  static String routePath = '/right-street-start';

  @override
  _RightStreetStartWidgetState createState() => _RightStreetStartWidgetState();
}

class _RightStreetStartWidgetState extends State<RightStreetStartWidget> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  String? _deceasedName;
  int _currentImageIndex = 0;
  double _zoom = 1.0;
  Offset _pan = Offset.zero;
  
  // Right Street images (using the images from the Right Street folder)
  final List<String> _rightStreetImages = [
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
      _currentImageIndex = (_currentImageIndex + 1) % _rightStreetImages.length;
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _previousImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex - 1 + _rightStreetImages.length) % _rightStreetImages.length;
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

  void _zoomIn() {
    setState(() {
      _zoom = (_zoom * 1.2).clamp(0.5, 3.0);
    });
  }

  void _zoomOut() {
    setState(() {
      _zoom = (_zoom / 1.2).clamp(0.5, 3.0);
    });
  }

  void _navigateToSection(String sectionName) {
    // Navigate to the appropriate section based on the name
    switch (sectionName) {
      case 'Section 14':
        context.pushNamed(Nav14Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 15':
        context.pushNamed(Nav15Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 16':
        context.pushNamed(Nav16Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 17':
        context.pushNamed(Nav17Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 18':
        context.pushNamed(Nav18Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 19':
        context.pushNamed(Nav19Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 20':
        context.pushNamed(Nav20Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 21':
        context.pushNamed(Nav21Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 22':
        context.pushNamed(Nav22Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 23':
        context.pushNamed(Nav23Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 24':
        context.pushNamed(Nav24Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 25':
        context.pushNamed(Nav25Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 26':
        context.pushNamed(Nav26Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 27':
        context.pushNamed(Nav27Widget.routeName, extra: {'deceasedName': _deceasedName});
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
            'Right Street Navigation',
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
              // Image Viewer with Zoom Controls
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
                    child: Stack(
                      children: [
                        GestureDetector(
                          onScaleUpdate: (ScaleUpdateDetails details) {
                            setState(() {
                              _zoom = (_zoom * details.scale).clamp(0.5, 3.0); // Extended zoom range: zoom out to see more, zoom in for detailfluErR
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
                              _rightStreetImages[_currentImageIndex],
                              fit: BoxFit.contain,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                        ),
                        
                        // Zoom Controls - Bottom Right Corner
                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: Column(
                            children: [
                              // Zoom In Button
                              _buildZoomButton(
                                onPressed: _zoomIn,
                                icon: Icons.zoom_in,
                                tooltip: 'Zoom In',
                              ),
                              SizedBox(height: 8),
                              // Zoom Out Button
                              _buildZoomButton(
                                onPressed: _zoomOut,
                                icon: Icons.zoom_out,
                                tooltip: 'Zoom Out',
                              ),
                            ],
                          ),
                        ),
                      ],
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
              
              // Section Navigation - Made scrollable to prevent overflow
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
                          'Navigate to Section:',
                          style: FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'Lexend Deca',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 16),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: 2.5,
                          ),
                          itemCount: 14, // Sections 14-27
                          itemBuilder: (context, index) {
                            final sectionNumber = index + 14;
                            return _buildSectionButton('Section $sectionNumber');
                          },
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

  Widget _buildSectionButton(String sectionName) {
    return ElevatedButton(
      onPressed: () => _navigateToSection(sectionName),
      style: ElevatedButton.styleFrom(
        backgroundColor: FlutterFlowTheme.of(context).primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      ),
      child: Text(
        sectionName,
        style: FlutterFlowTheme.of(context).bodySmall.override(
          fontFamily: 'Lexend Deca',
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildZoomButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String tooltip,
  }) {
    return Container(
      width: 45.0,
      height: 45.0,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(22.5),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8.0,
            offset: Offset(0.0, 4.0),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22.5),
          onTap: onPressed,
          child: Icon(
            icon,
            color: Colors.white,
            size: 20.0,
          ),
        ),
      ),
    );
  }
}
