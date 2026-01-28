import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../formnavigation/formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import 'nav28/nav28_widget.dart';
import 'nav29/nav29_widget.dart';
import 'nav30/nav30_widget.dart';
import 'nav31/nav31_widget.dart';
import 'nav32/nav32_widget.dart';
import 'nav33/nav33_widget.dart';
import 'nav34/nav34_widget.dart';
import 'nav35/nav35_widget.dart';
import 'nav36/nav36_widget.dart';

export '../formnavigation/formnavigation_model.dart';

class TopStreetStartWidget extends StatefulWidget {
  const TopStreetStartWidget({Key? key}) : super(key: key);

  static String routeName = 'top-street-start';
  static String routePath = '/top-street-start';

  @override
  _TopStreetStartWidgetState createState() => _TopStreetStartWidgetState();
}

class _TopStreetStartWidgetState extends State<TopStreetStartWidget> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  String? _deceasedName;
  int _currentImageIndex = 0;
  double _zoom = 1.0;
  Offset _pan = Offset.zero;
  
  // Top Street images (using the images from the Top Street folder)
  final List<String> _topStreetImages = [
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
      _currentImageIndex = (_currentImageIndex + 1) % _topStreetImages.length;
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _previousImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex - 1 + _topStreetImages.length) % _topStreetImages.length;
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

  void _navigateToSection(String sectionName) {
    // Navigate to the appropriate section based on the name
    switch (sectionName) {
      case 'Section 28':
        context.pushNamed(Nav28Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 29':
        context.pushNamed(Nav29Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 30':
        context.pushNamed(Nav30Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 31':
        context.pushNamed(Nav31Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 32':
        context.pushNamed(Nav32Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 33':
        context.pushNamed(Nav33Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 34':
        context.pushNamed(Nav34Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 35':
        context.pushNamed(Nav35Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 36':
        context.pushNamed(Nav36Widget.routeName, extra: {'deceasedName': _deceasedName});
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
            'Top Street Navigation',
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
                          _topStreetImages[_currentImageIndex],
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
                          itemCount: 9, // Sections 28-36
                          itemBuilder: (context, index) {
                            final sectionNumber = index + 28;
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
}
