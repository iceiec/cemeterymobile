import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../formnavigation/formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import 'navi1/navi1_widget.dart';
import 'nav2/nav2_widget.dart';
import 'nav3/nav3_widget.dart';
import 'nav4/nav4_widget.dart';
import 'nav5/nav5_widget.dart';
import 'nav6/nav6_widget.dart';
import 'nav7/nav7_widget.dart';
import 'nav8/nav8_widget.dart';
import 'nav9/nav9_widget.dart';
import 'nav10/nav10_widget.dart';
import 'nav11/nav11_widget.dart';
import 'nav12/nav12_widget.dart';
import 'nav13/nav13_widget.dart';

export '../formnavigation/formnavigation_model.dart';

class LeftStreetStartWidget extends StatefulWidget {
  const LeftStreetStartWidget({Key? key}) : super(key: key);

  static String routeName = 'left-street-start';
  static String routePath = '/left-street-start';

  @override
  _LeftStreetStartWidgetState createState() => _LeftStreetStartWidgetState();
}

class _LeftStreetStartWidgetState extends State<LeftStreetStartWidget> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  String? _deceasedName;
  int _currentImageIndex = 0;
  double _zoom = 1.0;
  Offset _pan = Offset.zero;
  
  // Left Street images (using the images from the Left Street folder)
  final List<String> _leftStreetImages = [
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
      _currentImageIndex = (_currentImageIndex + 1) % _leftStreetImages.length;
      _zoom = 1.0; // Start with screen-fit view to show full panoramic image
      _pan = Offset.zero;
    });
  }

  void _previousImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex - 1 + _leftStreetImages.length) % _leftStreetImages.length;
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
      case 'Section 1':
        context.pushNamed(Navi1Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 2':
        context.pushNamed(Nav2Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 3':
        context.pushNamed(Nav3Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 4':
        context.pushNamed(Nav4Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 5':
        context.pushNamed(Nav5Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 6':
        context.pushNamed(Nav6Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 7':
        context.pushNamed(Nav7Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 8':
        context.pushNamed(Nav8Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 9':
        context.pushNamed(Nav9Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 10':
        context.pushNamed(Nav10Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 11':
        context.pushNamed(Nav11Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 12':
        context.pushNamed(Nav12Widget.routeName, extra: {'deceasedName': _deceasedName});
        break;
      case 'Section 13':
        context.pushNamed(Nav13Widget.routeName, extra: {'deceasedName': _deceasedName});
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
            'Left Street Navigation',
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
                          _leftStreetImages[_currentImageIndex],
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
                          itemCount: 13, // Sections 1-13
                          itemBuilder: (context, index) {
                            final sectionNumber = index + 1;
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
