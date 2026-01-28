import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'formnavigation_model.dart';
export 'formnavigation_model.dart';

// MapArea class for interactive map kiosk
class MapArea {
  final String name;
  final String description;
  final Rect coordinates;
  final Color color;
  final String details;

  const MapArea({
    required this.name,
    required this.description,
    required this.coordinates,
    required this.color,
    required this.details,
  });
}

class FormnavigationWidget extends StatefulWidget {
  const FormnavigationWidget({Key? key}) : super(key: key);

  @override
  _FormnavigationWidgetState createState() => _FormnavigationWidgetState();
}

class _FormnavigationWidgetState extends State<FormnavigationWidget> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  
  // Image switching state
  bool _showAerialView = true;
  
  // Interactive Map Kiosk state
  bool _showInteractiveMap = false;
  String? _selectedMapArea;
  
  // Street View Walkthrough state
  bool _showStreetView = false;
  int _currentStreetViewIndex = 0;
  
  // Main Gate images for street view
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
  
  // Interactive map areas with coordinates and information
  final List<MapArea> _mapAreas = [
    MapArea(
      name: 'Main Gate',
      description: 'Main entrance to the cemetery',
      coordinates: Rect.fromLTWH(0.45, 0.85, 0.1, 0.1),
      color: Color(0xFFFF9800),
      details: 'Main access point with parking area',
    ),
    MapArea(
      name: 'P. Angeles Gate',
      description: 'Secondary entrance (Right Gate)',
      coordinates: Rect.fromLTWH(0.75, 0.45, 0.1, 0.1),
      color: Color(0xFFFFD54F),
      details: 'Alternative entrance for visitors',
    ),
    MapArea(
      name: 'Center Area',
      description: 'Central cemetery section',
      coordinates: Rect.fromLTWH(0.45, 0.45, 0.1, 0.1),
      color: Color(0xFF4CAF50),
      details: 'Main burial area with various lots',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _model = FormnavigationModel();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _toggleImage() {
    setState(() {
      _showAerialView = !_showAerialView;
    });
  }
  
  void _openInteractiveMap() {
    setState(() {
      _showInteractiveMap = true;
      _selectedMapArea = null;
    });
  }
  
  void _closeInteractiveMap() {
    setState(() {
      _showInteractiveMap = false;
      _selectedMapArea = null;
    });
  }
  
  void _onMapAreaTap(String areaName) {
    setState(() {
      _selectedMapArea = areaName;
    });
  }
  
  MapArea? _getMapAreaByName(String name) {
    try {
      return _mapAreas.firstWhere((area) => area.name == name);
    } catch (e) {
      return null;
    }
  }
  
  void _openStreetView() {
    setState(() {
      _showStreetView = true;
      _currentStreetViewIndex = 0;
    });
  }
  
  void _closeStreetView() {
    setState(() {
      _showStreetView = false;
      _currentStreetViewIndex = 0;
    });
  }
  
  void _nextStreetViewImage() {
    setState(() {
      _currentStreetViewIndex = (_currentStreetViewIndex + 1) % _mainGateImages.length;
    });
  }
  
  void _previousStreetViewImage() {
    setState(() {
      _currentStreetViewIndex = (_currentStreetViewIndex - 1 + _mainGateImages.length) % _mainGateImages.length;
    });
  }
  
  void _resetStreetViewZoom() {
    setState(() {
      // Reset zoom logic here
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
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
              title: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cemetery Navigation',
                    style: GoogleFonts.interTight(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1B5E20),
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    'Search and navigate to specific locations',
                    style: GoogleFonts.inter(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF757575),
                    ),
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 12.0, 8.0),
                  child: IconButton(
                    onPressed: () async {
                      Navigator.of(context).pop();
                    },
                    icon: Icon(
                      Icons.close_rounded,
                      color: Color(0xFF1B5E20),
                      size: 20.0,
                    ),
                  ),
                ),
              ],
              centerTitle: false,
              elevation: 0.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.0),
                  bottomRight: Radius.circular(16.0),
                ),
              ),
            ),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          // Picture Box Section
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.all(20.0),
                            padding: EdgeInsets.all(24.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 16.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.image_outlined,
                                      color: Color(0xFF1B5E20),
                                      size: 24.0,
                                    ),
                                    SizedBox(width: 12.0),
                                    Text(
                                      'Cemetery Map',
                                      style: GoogleFonts.interTight(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.0),
                                Container(
                                  width: double.infinity,
                                  height: 200.0,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF5F5F5),
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: Color(0xFFE0E0E0),
                                      width: 1.0,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16.0),
                                    child: Image.asset(
                                      _showAerialView
                                          ? 'assets/images/baliwag_city_aerial.png'
                                          : 'assets/images/baliwag_city_aerial_layer.png',
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16.0),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: _toggleImage,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Color(0xFF1B5E20),
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12.0),
                                          ),
                                        ),
                                        child: Text(
                                          _showAerialView ? 'Show Layer View' : 'Show Aerial View',
                                          style: GoogleFonts.interTight(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12.0),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: _openInteractiveMap,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Color(0xFF1B5E20),
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12.0),
                                          ),
                                        ),
                                        child: Text(
                                          'Open Interactive Map Kiosk',
                                          style: GoogleFonts.interTight(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Gates Section
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(horizontal: 20.0),
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 16.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gates',
                                  style: GoogleFonts.interTight(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                                SizedBox(height: 16.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildGateIndicator('P. Angeles Gate', Color(0xFFFFD54F), 'Right Gate'),
                                    _buildGateIndicator('Main Gate', Color(0xFFFF9800), 'Main Entrance'),
                                    _buildGateIndicator('Center', Color(0xFF4CAF50), 'Central Area'),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Search Section
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.all(20.0),
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 16.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.search_rounded,
                                      color: Color(0xFF1B5E20),
                                      size: 24.0,
                                    ),
                                    SizedBox(width: 12.0),
                                    Text(
                                      'Search Deceased',
                                      style: GoogleFonts.interTight(
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1B5E20),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.0),
                                TextFormField(
                                  controller: _searchController,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    labelText: 'Enter name to search...',
                                    labelStyle: GoogleFonts.inter(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF757575),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFFE0E0E0),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0xFF1B5E20),
                                        width: 2.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    filled: true,
                                    fillColor: Color(0xFFF8F9FA),
                                    contentPadding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                                  ),
                                  style: GoogleFonts.inter(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF1B5E20),
                                  ),
                                  maxLines: null,
                                ),
                              ],
                            ),
                          ),

                          // Search Results Section
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(horizontal: 20.0),
                            padding: EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 16.0,
                                  offset: Offset(0.0, 8.0),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Search Results',
                                  style: GoogleFonts.interTight(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1B5E20),
                                  ),
                                ),
                                SizedBox(height: 16.0),
                                // Placeholder for search results
                                Container(
                                  padding: EdgeInsets.all(20.0),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF8F9FA),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: Color(0xFFE0E0E0),
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Search for a deceased person to see results here',
                                      style: GoogleFonts.inter(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF757575),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        
        // Interactive Map Kiosk Overlay
        if (_showInteractiveMap)
          _buildInteractiveMapKiosk(),
          
        // Street View Overlay
        if (_showStreetView)
          _buildStreetViewOverlay(),
      ],
    );
  }

  Widget _buildGateIndicator(String name, Color color, String description) {
    return Column(
      children: [
        Container(
          width: 24.0,
          height: 24.0,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 8.0),
        Text(
          name,
          style: GoogleFonts.inter(
            fontSize: 12.0,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1B5E20),
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          description,
          style: GoogleFonts.inter(
            fontSize: 10.0,
            fontWeight: FontWeight.w400,
            color: Color(0xFF757575),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
  
  Widget _buildInteractiveMapKiosk() {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x20000000),
                    blurRadius: 8.0,
                    offset: Offset(0.0, 2.0),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.map_rounded,
                    color: Color(0xFF1B5E20),
                    size: 24.0,
                  ),
                  SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      'Interactive Cemetery Map',
                      style: GoogleFonts.interTight(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _closeInteractiveMap,
                    icon: Icon(
                      Icons.close_rounded,
                      color: Color(0xFF1B5E20),
                      size: 20.0,
                    ),
                  ),
                ],
              ),
            ),
            
            // Interactive Map Area
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x20000000),
                      blurRadius: 16.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: Stack(
                    children: [
                      // Base Map Image
                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/baliwag_city_aerial.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      
                      // Interactive Areas Overlay
                      ..._mapAreas.map((area) => Positioned(
                        left: area.coordinates.left * MediaQuery.of(context).size.width * 0.8,
                        top: area.coordinates.top * MediaQuery.of(context).size.height * 0.6,
                        child: GestureDetector(
                          onTap: () => _onMapAreaTap(area.name),
                          child: Container(
                            width: area.coordinates.width * MediaQuery.of(context).size.width * 0.8,
                            height: area.coordinates.height * MediaQuery.of(context).size.height * 0.6,
                            decoration: BoxDecoration(
                              color: area.color.withOpacity(_selectedMapArea == area.name ? 0.8 : 0.6),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: area.color,
                                width: _selectedMapArea == area.name ? 4.0 : 3.0,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: area.color.withOpacity(0.3),
                                  blurRadius: 8.0,
                                  offset: Offset(0.0, 2.0),
                                ),
                              ],
                            ),
                            child: _selectedMapArea == area.name
                                ? Center(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6.0),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0x20000000),
                                            blurRadius: 4.0,
                                            offset: Offset(0.0, 2.0),
                                          ),
                                        ],
                                      ),
                                      child: Text(
                                        area.name,
                                        style: GoogleFonts.inter(
                                          fontSize: 10.0,
                                          fontWeight: FontWeight.w600,
                                          color: area.color,
                                        ),
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      )).toList(),
                      
                      // Street View Button for Main Gate
                      Positioned(
                        left: 0.45 * MediaQuery.of(context).size.width * 0.8 + 20,
                        top: 0.85 * MediaQuery.of(context).size.height * 0.6 + 20,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x20000000),
                                blurRadius: 8.0,
                                offset: Offset(0.0, 2.0),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: _openStreetView,
                            icon: Icon(
                              Icons.streetview_rounded,
                              color: Color(0xFF1B5E20),
                              size: 20.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Information Panel
            if (_selectedMapArea != null)
              Container(
                width: double.infinity,
                margin: EdgeInsets.all(20.0),
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x20000000),
                      blurRadius: 16.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 16.0,
                          height: 16.0,
                          decoration: BoxDecoration(
                            color: _getMapAreaByName(_selectedMapArea!)?.color ?? Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 12.0),
                        Text(
                          _selectedMapArea!,
                          style: GoogleFonts.interTight(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.0),
                    Text(
                      _getMapAreaByName(_selectedMapArea!)?.description ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF757575),
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      _getMapAreaByName(_selectedMapArea!)?.details ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF757575),
                      ),
                    ),
                    SizedBox(height: 16.0),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedMapArea = null;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF1B5E20),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 12.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            child: Text(
                              'Navigate to Area',
                              style: GoogleFonts.interTight(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.0),
                        if (_selectedMapArea == 'Main Gate')
                          ElevatedButton(
                            onPressed: _openStreetView,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF2196F3),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            child: Text(
                              'Street View',
                              style: GoogleFonts.interTight(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        SizedBox(width: 12.0),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedMapArea = null;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFE8F5E8),
                            foregroundColor: Color(0xFF1B5E20),
                            padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              side: BorderSide(
                                color: Color(0xFF1B5E20),
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: Text(
                            'Clear Selection',
                            style: GoogleFonts.interTight(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            
            // Legend
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x10000000),
                    blurRadius: 8.0,
                    offset: Offset(0.0, 2.0),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Map Legend',
                    style: GoogleFonts.interTight(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 8.0,
                    children: _mapAreas.map((area) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 12.0,
                          height: 12.0,
                          decoration: BoxDecoration(
                            color: area.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 8.0),
                        Text(
                          area.name,
                          style: GoogleFonts.inter(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF757575),
                          ),
                        ),
                      ],
                    )).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStreetViewOverlay() {
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            // Street View Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x20000000),
                    blurRadius: 8.0,
                    offset: Offset(0.0, 2.0),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.streetview_rounded,
                    color: Color(0xFF1B5E20),
                    size: 24.0,
                  ),
                  SizedBox(width: 12.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Main Gate Street View',
                          style: GoogleFonts.interTight(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        Text(
                          'Image ${_currentStreetViewIndex + 1} of ${_mainGateImages.length}',
                          style: GoogleFonts.inter(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF757575),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _closeStreetView,
                    icon: Icon(
                      Icons.close_rounded,
                      color: Color(0xFF1B5E20),
                      size: 20.0,
                    ),
                  ),
                ],
              ),
            ),
            
            // Street View Image Area
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x20000000),
                      blurRadius: 16.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: InteractiveViewer(
                    minScale: 1.2, // Start more zoomed in for better detail
                    maxScale: 3.0, // Allow higher zoom for detailed examination
                    child: Image.asset(
                      _mainGateImages[_currentStreetViewIndex],
                      fit: BoxFit.contain, // Keep contain to show full panoramic image
                    ),
                  ),
                ),
              ),
            ),
            
            // Street View Controls
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(20.0),
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.0),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x20000000),
                    blurRadius: 16.0,
                    offset: Offset(0.0, 8.0),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Navigation Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: _previousStreetViewImage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1B5E20),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          '← Previous',
                          style: GoogleFonts.interTight(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _resetStreetViewZoom,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF757575),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          'Reset View',
                          style: GoogleFonts.interTight(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _nextStreetViewImage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF1B5E20),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Text(
                          'Next →',
                          style: GoogleFonts.interTight(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16.0),
                  
                  // Progress Indicator
                  Row(
                    children: [
                      Text(
                        'Progress:',
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF757575),
                        ),
                      ),
                      SizedBox(width: 12.0),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: (_currentStreetViewIndex + 1) / _mainGateImages.length,
                          backgroundColor: Color(0xFFE0E0E0),
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                        ),
                      ),
                      SizedBox(width: 12.0),
                      Text(
                        '${_currentStreetViewIndex + 1}/${_mainGateImages.length}',
                        style: GoogleFonts.inter(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16.0),
                  
                  // Instructions
                  Container(
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: Color(0xFF1B5E20),
                          size: 20.0,
                        ),
                        SizedBox(width: 12.0),
                        Expanded(
                          child: Text(
                            'Pinch to zoom • Drag to pan • Use buttons to navigate between images',
                            style: GoogleFonts.inter(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF757575),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
