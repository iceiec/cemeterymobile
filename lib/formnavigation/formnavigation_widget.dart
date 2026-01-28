import 'dart:async';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'formnavigation_model.dart';
import 'deceased_database.dart';
export 'formnavigation_model.dart';

class FormnavigationWidget extends StatefulWidget {
  const FormnavigationWidget({super.key});

  static String routeName = 'formnavigation';
  static String routePath = '/formnavigation';

  @override
  State<FormnavigationWidget> createState() => _FormnavigationWidgetState();
}

class _FormnavigationWidgetState extends State<FormnavigationWidget>
    with TickerProviderStateMixin {
  late FormnavigationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  // Simple panorama viewer
  bool _showPanoramaView = false;
  String? _selectedStreet;
  int _currentImageIndex = 0;
  Timer? _autoNavigationTimer;
  bool _isAutoNavigating = true;
  bool _showExplorationInstructions = true; // Show exploration instructions initially
  
  // Transformation controller for panorama viewer
  TransformationController? _transformationController;
  

  // Search results
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  
  // Panorama image data for each street with new naming convention
  final Map<String, List<String>> _street360Images = {
    'Center': [
      'assets/images/cloud_storage_backup/BSS-IMG-1.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-2.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-3.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-4.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-5.jpg',
    ],
    'Right Street': [
      'assets/images/cloud_storage_backup/RS-IMG-1.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-2.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-3.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-4.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-5.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-6.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-7.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-8.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-9.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-10.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-11.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-12.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-13.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-14.jpg',
      'assets/images/cloud_storage_backup/RS-IMG-15.jpg',
    ],
    'Left Street': [
      'assets/images/cloud_storage_backup/LS-IMG-1.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-2.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-3.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-4.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-5.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-6.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-7.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-8.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-9.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-10.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-11.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-12.jpg',
      'assets/images/cloud_storage_backup/LS-IMG-13.jpg',
    ],
    'Top Street': [
      'assets/images/cloud_storage_backup/TS-IMG-1.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-2.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-3.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-4.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-5.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-6.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-7.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-8.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-9.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-10.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-11.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-12.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-13.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-14.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-15.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-16.jpg',
      'assets/images/cloud_storage_backup/TS-IMG-17.jpg',
    ],
    'Main Gate': [
      'assets/images/cloud_storage_backup/BSS-IMG-1.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-2.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-3.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-4.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-5.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-6.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-7.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-8.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-9.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-10.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-11.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-12.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-13.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-14.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-15.jpg',
      'assets/images/cloud_storage_backup/BSS-IMG-16.jpg',
    ],
  };

  // Street options with simplified information
  final List<Map<String, dynamic>> _streetOptions = [
    {
      'name': 'Center',
      'icon': Icons.center_focus_strong,
      'color': Color(0xFF1B5E20),
      'route': '/center-start',
    },
    {
      'name': 'Right Street',
      'icon': Icons.turn_right,
      'color': Colors.blue,
      'route': '/right-street-start',
    },
    {
      'name': 'Left Street',
      'icon': Icons.turn_left,
      'color': Colors.green,
      'route': '/left-street-start',
    },
    {
      'name': 'Top Street',
      'icon': Icons.keyboard_arrow_up,
      'color': Colors.orange,
      'route': '/top-street-start',
    },
  ];


  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormnavigationModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    
    // Initialize transformation controller for panorama viewer
    _transformationController = TransformationController();
  }

  @override
  void dispose() {
    _stopAutoNavigation();
    _model.dispose();
    super.dispose();
  }

  // Simple panorama viewer methods
  void _openPanoramaView(String streetName) {
    print('🚪 Opening panorama view for: $streetName');
    // Stop any existing auto navigation first
    _stopAutoNavigation();
    setState(() {
      _selectedStreet = streetName;
      _showPanoramaView = true;
      _currentImageIndex = 0;
      _showExplorationInstructions = true; // Show instructions when opening
    });
    // Reset transformation when opening panorama view
    _transformationController?.value = Matrix4.identity();
    
    // Set initial scale and center position after a brief delay to ensure the widget is built
    Future.delayed(Duration(milliseconds: 100), () {
      if (mounted && _transformationController != null) {
        final initialScale = _getInitialScale(context);
        // Create a transformation that centers the image and applies the initial scale
        // For panorama images, we want to show the middle/center portion, not the top
        final matrix = Matrix4.identity()
          ..translate(0.0, -0.2, 0.0) // Move up slightly to show center of panorama instead of top
          ..scale(initialScale);
        _transformationController!.value = matrix;
      }
    });
    
    print('✅ Panorama view state updated - selectedStreet: $_selectedStreet, showPanorama: $_showPanoramaView, currentIndex: $_currentImageIndex');
    _startAutoNavigation();
    
    // Hide exploration instructions after 5 seconds
    Timer(Duration(seconds: 5), () {
      if (mounted && _showPanoramaView) {
        setState(() {
          _showExplorationInstructions = false;
        });
      }
    });
  }

  void _closePanoramaView() {
    print('🚪 Closing panorama view...');
    _stopAutoNavigation();
    setState(() {
      _showPanoramaView = false;
      _selectedStreet = null;
    });
    print('✅ Panorama view closed - showPanorama: $_showPanoramaView, selectedStreet: $_selectedStreet');
  }

  // Auto-navigation methods
  void _startAutoNavigation() {
    print('🔄 Starting auto-navigation...');
    _stopAutoNavigation(); // Stop any existing timer
    _autoNavigationTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      print('⏰ Auto-navigation timer tick - showPanorama: $_showPanoramaView, isAutoNavigating: $_isAutoNavigating');
      if (_showPanoramaView && _isAutoNavigating) {
        print('🖼️ Advancing to next image...');
        _nextImage();
      } else {
        print('❌ Auto-navigation conditions not met');
      }
    });
    print('✅ Auto-navigation timer started');
  }

  void _stopAutoNavigation() {
    print('⏹️ Stopping auto-navigation timer...');
    _autoNavigationTimer?.cancel();
    _autoNavigationTimer = null;
    print('✅ Auto-navigation timer stopped');
  }

  void _toggleAutoNavigation() {
    print('🔄 Toggling auto-navigation from $_isAutoNavigating to ${!_isAutoNavigating}');
    setState(() {
      _isAutoNavigating = !_isAutoNavigating;
    });
    if (_isAutoNavigating) {
      print('▶️ Starting auto-navigation...');
      _startAutoNavigation();
    } else {
      print('⏸️ Stopping auto-navigation...');
      _stopAutoNavigation();
    }
  }
  
  void _nextImage() {
    print('🖼️ _nextImage called - selectedStreet: $_selectedStreet, currentIndex: $_currentImageIndex');
    if (_selectedStreet != null) {
      final images = _street360Images[_selectedStreet]!;
      print('📸 Total images for $_selectedStreet: ${images.length}');
      setState(() {
        _currentImageIndex = (_currentImageIndex + 1) % images.length;
      });
      // Reset transformation when switching images to center position
      _transformationController?.value = Matrix4.identity();
      print('✅ Image index updated to: $_currentImageIndex');
    } else {
      print('❌ No street selected for next image');
    }
  }
  
  void _previousImage() {
    if (_selectedStreet != null) {
      final images = _street360Images[_selectedStreet]!;
      setState(() {
        _currentImageIndex = (_currentImageIndex - 1 + images.length) % images.length;
      });
      // Reset transformation when switching images to center position
      _transformationController?.value = Matrix4.identity();
    }
  }








  // Search methods for deceased names
  void _searchDeceased(String searchTerm) {
    if (searchTerm.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      // Use the enhanced search method from DeceasedDatabase
      _searchResults = DeceasedDatabase.searchDeceased(searchTerm);
    });

    print('Search results for "$searchTerm": ${_searchResults.length} found');
  }

  void _navigateToDeceasedLocation(Map<String, dynamic> deceased) {
    final imageFile = deceased['imageFile'];
    final street = DeceasedDatabase.getStreetFromImageFile(imageFile);
    
    print('Navigating to deceased location: ${deceased['name']} in $imageFile (Street: $street)');
    
    // Show starting point selection dialog
    _showStartingPointSelection(deceased);
  }

  void _showStartingPointSelection(Map<String, dynamic> deceased) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.8,
              maxWidth: MediaQuery.of(context).size.width * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Fixed Header
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFF1B5E20).withOpacity(0.05),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Color(0xFF1B5E20), size: 24),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Choose Starting Point',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1B5E20),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Found: ${deceased['name']}',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF757575),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Scrollable Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Color(0xFF1B5E20).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Color(0xFF1B5E20).withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Location Details:',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Location: ${deceased['location']}',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: Color(0xFF757575),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(height: 20),
                        
                        Text(
                          'Choose where you want to start your journey:',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        
                        SizedBox(height: 16),
                        
                        // Starting point options with reduced spacing
                        _buildStartingPointOption(
                          context,
                          'Main Gate',
                          'Start from the main entrance and navigate through all sections',
                          Icons.door_front_door,
                          Color(0xFF1B5E20),
                          () => _navigateFromStartingPoint(deceased, 'Main Gate'),
                        ),
                        SizedBox(height: 10),
                        _buildStartingPointOption(
                          context,
                          'Right Street',
                          'Start from the right side and navigate to the location',
                          Icons.turn_right,
                          Colors.blue,
                          () => _navigateFromStartingPoint(deceased, 'Right Street'),
                        ),
                        SizedBox(height: 10),
                        _buildStartingPointOption(
                          context,
                          'Left Street',
                          'Start from the left side and navigate to the location',
                          Icons.turn_left,
                          Colors.green,
                          () => _navigateFromStartingPoint(deceased, 'Left Street'),
                        ),
                        SizedBox(height: 10),
                        _buildStartingPointOption(
                          context,
                          'Top Street',
                          'Start from the top section and navigate to the location',
                          Icons.keyboard_arrow_up,
                          Colors.orange,
                          () => _navigateFromStartingPoint(deceased, 'Top Street'),
                        ),
                        SizedBox(height: 10),
                        _buildStartingPointOption(
                          context,
                          'Direct Navigation',
                          'Go directly to the specific location',
                          Icons.navigation,
                          Colors.purple,
                          () => _navigateDirectlyToLocation(deceased),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Fixed Footer with Action Buttons
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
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
        );
      },
    );
  }

  Widget _buildStartingPointOption(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 18,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Color(0xFF757575),
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color.withOpacity(0.5),
              size: 14,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateFromStartingPoint(Map<String, dynamic> deceased, String startingPoint) {
    Navigator.of(context).pop(); // Close dialog
    
    final imageFile = deceased['imageFile'];
    final targetStreet = DeceasedDatabase.getStreetFromImageFile(imageFile);
    
    print('Navigating from $startingPoint to ${deceased['name']} in $imageFile (Target Street: $targetStreet)');
    
    // Show confirmation message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting from $startingPoint to navigate to ${deceased['name']}'),
        duration: Duration(seconds: 2),
        backgroundColor: Color(0xFF1B5E20),
      ),
    );
    
    // Open panorama view from the selected starting point
    setState(() {
      _selectedStreet = startingPoint;
      _showPanoramaView = true;
      _currentImageIndex = 0; // Start from beginning of selected street
    });
    // Reset transformation when opening panorama view
    _transformationController?.value = Matrix4.identity();
    
    // Show navigation instructions
    _showNavigationInstructions(deceased, startingPoint);
  }

  void _navigateDirectlyToLocation(Map<String, dynamic> deceased) {
    Navigator.of(context).pop(); // Close dialog
    
    final imageFile = deceased['imageFile'];
    final imageIndex = deceased['imageIndex'];
    
    print('Direct navigation to ${deceased['name']} in $imageFile');
    print('Database imageIndex: $imageIndex');
    
    // Determine which street the deceased is in based on imageFile
    String targetStreet = _getStreetFromImageFile(imageFile);
    print('Target street: $targetStreet');
    
    // Calculate the correct array index
    int arrayIndex = _getImageIndexInStreet(imageFile, imageIndex, targetStreet);
    print('Calculated array index: $arrayIndex');
    
    // Open panorama view and navigate to specific image
    setState(() {
      _selectedStreet = targetStreet;
      _showPanoramaView = true;
      _currentImageIndex = arrayIndex;
    });
    
    // Reset transformation when opening panorama view
    _transformationController?.value = Matrix4.identity();
    
    print('Set _currentImageIndex to: $arrayIndex');
    print('Set _selectedStreet to: $targetStreet');
    
    // Add a small delay to ensure state is properly updated
    Future.delayed(Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          // Force rebuild to ensure panorama shows correct image
        });
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Directly navigating to ${deceased['name']} in ${deceased['location']}'),
        duration: Duration(seconds: 2),
        backgroundColor: Color(0xFF1B5E20),
      ),
    );
  }

  String _getStreetFromImageFile(String imageFile) {
    if (imageFile.startsWith('RS-IMG')) {
      return 'Right Street';
    } else if (imageFile.startsWith('LS-IMG')) {
      return 'Left Street';
    } else if (imageFile.startsWith('TS-IMG')) {
      return 'Top Street';
    } else if (imageFile.startsWith('BSS-IMG')) {
      return 'Main Gate';
    }
    return 'Main Gate'; // Default fallback
  }

  int _getImageIndexInStreet(String imageFile, int globalImageIndex, String targetStreet) {
    // Convert 1-based database index to 0-based array index
    // Database uses imageIndex: 1, 2, 3... but arrays start at 0
    return (globalImageIndex - 1).clamp(0, 100); // Ensure it's not negative
  }

  void _showNavigationInstructions(Map<String, dynamic> deceased, String startingPoint) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.directions, color: Color(0xFF1B5E20)),
              SizedBox(width: 8),
              Text('Navigation Instructions'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Starting from: $startingPoint',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1B5E20),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Destination: ${deceased['name']}',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Location: ${deceased['location']}',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Color(0xFF757575),
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF1B5E20).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xFF1B5E20).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Navigation Tips:',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• Use the panorama viewer to explore panoramic images',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                    Text(
                      '• Pinch to zoom in/out and drag to pan around the image',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                    Text(
                      '• Use arrow buttons to move between different locations',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                    Text(
                      '• Look for landmarks and section markers to guide your way',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                    Text(
                      '• The target location will be in the ${deceased['imageFile']} section',
                      style: GoogleFonts.inter(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Got it!'),
            ),
          ],
        );
      },
    );
  }

  void _clearSearch() {
    setState(() {
      _searchResults = [];
      _isSearching = false;
    });
    _model.textController?.clear();
  }

  void _zoomIn() {
    final currentScale = _transformationController?.value.getMaxScaleOnAxis() ?? 1.0;
    final newScale = (currentScale * 1.2).clamp(0.5, 3.0);
    final matrix = Matrix4.identity()..scale(newScale);
    _transformationController?.value = matrix;
  }

  void _zoomOut() {
    final currentScale = _transformationController?.value.getMaxScaleOnAxis() ?? 1.0;
    final newScale = (currentScale / 1.2).clamp(0.5, 3.0);
    final matrix = Matrix4.identity()..scale(newScale);
    _transformationController?.value = matrix;
  }

  // Get optimal image fit based on screen size and orientation
  BoxFit _getOptimalImageFit(BuildContext context) {
    // For panorama exploration, use cover to fill the entire screen
    // Users can then pan around to see different parts in 360°
    return BoxFit.cover;
  }

  // Get optimal zoom settings based on screen size
  Map<String, double> _getOptimalZoomSettings(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallPhone = size.width < 400;
    
    if (isSmallPhone) {
      return {
        'minScale': 0.8, // Allow some zoom out while maintaining screen coverage
        'maxScale': 3.0, // Allow zoom in for detail exploration
      };
    } else {
      return {
        'minScale': 0.7, // Allow some zoom out while maintaining screen coverage
        'maxScale': 2.5, // Allow zoom in for detail exploration
      };
    }
  }

  // Get initial scale for panorama images based on screen size
  double _getInitialScale(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    
    // Start with a scale that fills the screen for full 360° exploration
    if (orientation == Orientation.portrait) {
      if (size.width < 400) {
        return 1.0; // Fill screen on small phones
      } else {
        return 0.9; // Fill screen on larger phones
      }
    }
    
    // For landscape mode, fill screen for full 360° exploration
    return 0.8;
  }

  @override
  Widget build(BuildContext context) {
    print('🏗️ Building FormnavigationWidget - showPanorama: $_showPanoramaView, selectedStreet: $_selectedStreet');
    return Stack(
      children: [
        Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFFF8F9FA),
            appBar: AppBar(
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Color(0xFFF5F9F5),
                    ],
                  ),
                ),
              ),
              title: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF1B5E20).withOpacity(0.3),
                              blurRadius: 8.0,
                              offset: Offset(0.0, 2.0),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.explore,
                          color: Colors.white,
                          size: 20.0,
                        ),
                      ),
                      SizedBox(width: 12.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cemetery Navigation',
                              style: GoogleFonts.interTight(
                                fontSize: 20.0,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1B5E20),
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              'Search and explore panoramic cemetery views',
                              style: GoogleFonts.inter(
                                fontSize: 13.0,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF757575),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 12.0, 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF1B5E20).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () async {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        Icons.close_rounded,
                        color: Color(0xFF1B5E20),
                        size: 22.0,
                      ),
                    ),
                  ),
                ),
              ],
              centerTitle: false,
              elevation: 0.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0),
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
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height * 0.6,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            // Deceased Name Input Section
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.all(20.0),
                              padding: EdgeInsets.all(24.0),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white,
                                    Color(0xFFFAFDFA),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(24.0),
                                border: Border.all(
                                  color: Color(0xFF1B5E20).withOpacity(0.1),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF1B5E20).withOpacity(0.08),
                                    blurRadius: 20.0,
                                    offset: Offset(0.0, 10.0),
                                    spreadRadius: 2.0,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(12.0),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFF1B5E20),
                                              Color(0xFF2E7D32),
                                            ],
                                          ),
                                          borderRadius: BorderRadius.circular(14.0),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Color(0xFF1B5E20).withOpacity(0.3),
                                              blurRadius: 8.0,
                                              offset: Offset(0.0, 4.0),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          Icons.person_search,
                                          color: Colors.white,
                                          size: 24.0,
                                        ),
                                      ),
                                      SizedBox(width: 16.0),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Search Deceased',
                                              style: GoogleFonts.interTight(
                                                fontSize: 20.0,
                                                fontWeight: FontWeight.w700,
                                                color: Color(0xFF1B5E20),
                                                letterSpacing: -0.3,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 2.0),
                                            Text(
                                              'Find graves by name',
                                              style: GoogleFonts.inter(
                                                fontSize: 12.0,
                                                color: Color(0xFF757575),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.0),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0xFF1B5E20).withOpacity(0.1),
                                          blurRadius: 12.0,
                                          offset: Offset(0.0, 4.0),
                                        ),
                                      ],
                                    ),
                                    child: TextFormField(
                                      controller: _model.textController,
                                      focusNode: _model.textFieldFocusNode,
                                      onChanged: (value) {
                                        _searchDeceased(value);
                                      },
                                      style: GoogleFonts.inter(
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF1B5E20),
                                      ),
                                      decoration: InputDecoration(
                                        labelText: 'Deceased Name',
                                        labelStyle: GoogleFonts.inter(
                                          color: Color(0xFF757575),
                                          fontWeight: FontWeight.w500,
                                        ),
                                        hintText: 'Enter the full name to search',
                                        hintStyle: GoogleFonts.inter(
                                          color: Color(0xFFBDBDBD),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                          borderSide: BorderSide(
                                            color: Color(0xFFE0E0E0),
                                            width: 1.5,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                          borderSide: BorderSide(
                                            color: Color(0xFFE0E0E0),
                                            width: 1.5,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(16.0),
                                          borderSide: BorderSide(
                                            color: Color(0xFF1B5E20),
                                            width: 2.5,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 20.0,
                                          vertical: 18.0,
                                        ),
                                        suffixIcon: Container(
                                          margin: EdgeInsets.all(6.0),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xFF1B5E20),
                                                Color(0xFF2E7D32),
                                              ],
                                            ),
                                            borderRadius: BorderRadius.circular(10.0),
                                          ),
                                          child: IconButton(
                                            icon: Icon(
                                              Icons.search,
                                              color: Colors.white,
                                            ),
                                            onPressed: () {
                                              _searchDeceased(_model.textController?.text ?? '');
                                            },
                                          ),
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.trim().isEmpty) {
                                          return 'Please enter the deceased name';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  
                                  // Search Results
                                  if (_isSearching || _searchResults.isNotEmpty) ...[
                                    SizedBox(height: 16.0),
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF8F9FA),
                                        borderRadius: BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color: Color(0xFFE0E0E0),
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                _isSearching ? 'Searching...' : 'Search Results (${_searchResults.length})',
                                                style: GoogleFonts.inter(
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF1B5E20),
                                                ),
                                              ),
                                              if (_searchResults.isNotEmpty)
                                                TextButton(
                                                  onPressed: _clearSearch,
                                                  child: Text(
                                                    'Clear',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12.0,
                                                      color: Color(0xFF1B5E20),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          if (_isSearching) ...[
                                            SizedBox(height: 12.0),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 16.0,
                                                  height: 16.0,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2.0,
                                                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1B5E20)),
                                                  ),
                                                ),
                                                SizedBox(width: 8.0),
                                                Text(
                                                  'Searching for deceased names...',
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12.0,
                                                    color: Color(0xFF757575),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                          if (_searchResults.isNotEmpty) ...[
                                            SizedBox(height: 12.0),
                                            ...(_searchResults.map((deceased) => Container(
                                              margin: EdgeInsets.only(bottom: 8.0),
                                              padding: EdgeInsets.all(12.0),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(8.0),
                                                border: Border.all(
                                                  color: Color(0xFFE0E0E0),
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          deceased['name'],
                                                          style: GoogleFonts.inter(
                                                            fontSize: 14.0,
                                                            fontWeight: FontWeight.w600,
                                                            color: Color(0xFF1B5E20),
                                                          ),
                                                          maxLines: 2,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      ElevatedButton(
                                                        onPressed: () => _navigateToDeceasedLocation(deceased),
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor: Color(0xFF1B5E20),
                                                          foregroundColor: Colors.white,
                                                          elevation: 0.0,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(6.0),
                                                          ),
                                                          padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                                                        ),
                                                        child: Text(
                                                          'Go to Location',
                                                          style: GoogleFonts.inter(
                                                            fontSize: 11.0,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 4.0),
                                                  Row(
                                                    children: [
                                                      Icon(
                                                        Icons.location_on,
                                                        size: 14.0,
                                                        color: Color(0xFF757575),
                                                      ),
                                                      SizedBox(width: 4.0),
                                                      Expanded(
                                                        child: Text(
                                                          '${DeceasedDatabase.getStreetFromImageFile(deceased['imageFile'])} - ${deceased['location']}',
                                                          style: GoogleFonts.inter(
                                                            fontSize: 12.0,
                                                            color: Color(0xFF757575),
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  if (deceased['birthDate'].isNotEmpty || deceased['deathDate'].isNotEmpty) ...[
                                                    SizedBox(height: 2.0),
                                                    Text(
                                                      '${deceased['birthDate']} - ${deceased['deathDate']}',
                                                      style: GoogleFonts.inter(
                                                        fontSize: 11.0,
                                                        color: Color(0xFF9E9E9E),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            )).toList()),
                                          ],
                                          if (_isSearching && _searchResults.isEmpty) ...[
                                            SizedBox(height: 12.0),
                                            Container(
                                              padding: EdgeInsets.all(16.0),
                                              decoration: BoxDecoration(
                                                color: Color(0xFFFFF3E0),
                                                borderRadius: BorderRadius.circular(8.0),
                                                border: Border.all(
                                                  color: Color(0xFFFFB74D),
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.search_off,
                                                    color: Color(0xFFFF9800),
                                                    size: 20.0,
                                                  ),
                                                  SizedBox(width: 12.0),
                                                  Expanded(
                                                    child: Text(
                                                      'No deceased records found matching "${_model.textController?.text ?? ""}"',
                                                      style: GoogleFonts.inter(
                                                        fontSize: 14.0,
                                                        color: Color(0xFFE65100),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            
                            // Street Selection Section
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.all(20.0),
                              padding: EdgeInsets.all(24.0),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white,
                                    Color(0xFFFAFDFA),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(24.0),
                                border: Border.all(
                                  color: Color(0xFF1B5E20).withOpacity(0.1),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF1B5E20).withOpacity(0.08),
                                    blurRadius: 20.0,
                                    offset: Offset(0.0, 10.0),
                                    spreadRadius: 2.0,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(14.0),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFF1B5E20),
                                              Color(0xFF2E7D32),
                                            ],
                                          ),
                                          borderRadius: BorderRadius.circular(16.0),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Color(0xFF1B5E20).withOpacity(0.3),
                                              blurRadius: 10.0,
                                              offset: Offset(0.0, 4.0),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          Icons.explore,
                                          color: Colors.white,
                                          size: 26.0,
                                        ),
                                      ),
                                      SizedBox(width: 16.0),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Select Starting Street',
                                              style: GoogleFonts.interTight(
                                                fontSize: 22.0,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF1B5E20),
                                                letterSpacing: -0.5,
                                              ),
                                            ),
                                            SizedBox(height: 4.0),
                                            Text(
                                              'Choose your starting point to explore',
                                              style: GoogleFonts.inter(
                                                fontSize: 13.0,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xFF757575),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 24.0),
                                  
                                  // Street Options Grid with improved responsive layout
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      final screenWidth = MediaQuery.of(context).size.width;
                                      final isMobile = screenWidth < 600;
                                      final isTablet = screenWidth >= 600 && screenWidth < 900;
                                      
                                      // Responsive grid configuration
                                      final crossAxisCount = isMobile ? 2 : isTablet ? 3 : 4;
                                      final aspectRatio = isMobile ? 1.0 : isTablet ? 1.1 : 1.2;
                                      final spacing = isMobile ? 12.0 : isTablet ? 16.0 : 20.0;
                                      
                                      return GridView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: crossAxisCount,
                                          crossAxisSpacing: spacing,
                                          mainAxisSpacing: spacing,
                                          childAspectRatio: aspectRatio,
                                    ),
                                    itemCount: _streetOptions.length,
                                    itemBuilder: (context, index) {
                                      final street = _streetOptions[index];
                                      return _buildStreetOptionCard(street, index);
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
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
        
        // Panorama View Overlay - positioned on top of everything
        if (_showPanoramaView)
          Positioned.fill(
            child: _buildPanoramaViewOverlay(),
          ),
      ],
    );
  }

  Widget _buildStreetOptionCard(Map<String, dynamic> street, int index) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isSmallCard = constraints.maxWidth < 180;
        final isMobile = screenWidth < 600;
        final isTablet = screenWidth >= 600 && screenWidth < 900;
        
        // Responsive padding
        final cardPadding = isMobile 
          ? (isSmallCard ? 12.0 : 16.0)
          : isTablet 
            ? 18.0 
            : 20.0;
        
        // Responsive border radius
        final borderRadius = isMobile ? 20.0 : isTablet ? 24.0 : 28.0;
        
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            street['color'].withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: street['color'].withOpacity(0.3),
          width: isMobile ? 2.0 : 2.5,
        ),
        // Removed glow effect - only subtle shadow for depth
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: isMobile ? 8.0 : 12.0,
            offset: Offset(0.0, isMobile ? 3.0 : 4.0),
            spreadRadius: 0.0,
          ),
        ],
      ),
      child: Padding(
            padding: EdgeInsets.all(cardPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with enhanced styling - responsive and no glow
            Container(
              padding: EdgeInsets.all(
                isMobile 
                  ? (isSmallCard ? 10.0 : 14.0)
                  : isTablet 
                    ? 16.0 
                    : 18.0
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    street['color'].withOpacity(0.9),
                    street['color'],
                  ],
                ),
                borderRadius: BorderRadius.circular(isMobile ? 16.0 : 20.0),
                border: Border.all(
                  color: Colors.white.withOpacity(0.5),
                  width: isMobile ? 2.0 : 2.5,
                ),
                // Removed glow effect - only subtle shadow for depth
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: isMobile ? 6.0 : 8.0,
                    offset: Offset(0.0, isMobile ? 2.0 : 3.0),
                    spreadRadius: 0.0,
                  ),
                ],
              ),
              child: Icon(
                street['icon'],
                size: isMobile 
                  ? (isSmallCard ? 24.0 : 28.0)
                  : isTablet 
                    ? 32.0 
                    : 36.0,
                color: Colors.white,
              ),
            ),
                SizedBox(height: isSmallCard ? 8.0 : 12.0),
            
                
                // Enhanced Action Buttons - Stack vertically on small cards
                if (isSmallCard) ...
                  _buildVerticalButtons(street)
                else ...
                  _buildHorizontalButtons(street),
              ],
            ),
          ),
        );
      },
    );
  }
  
  List<Widget> _buildVerticalButtons(Map<String, dynamic> street) {
    return [
      // View Button - responsive and no glow
      SizedBox(
        width: double.infinity,
        height: 36.0,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                street['color'].withOpacity(0.9),
                street['color'],
              ],
            ),
            borderRadius: BorderRadius.circular(10.0),
            // Removed glow effect - only subtle shadow for depth
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4.0,
                offset: Offset(0.0, 2.0),
                spreadRadius: 0.0,
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () {
              print('🎬 View button pressed for: ${street['name']}');
              _openPanoramaView(street['name']);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              elevation: 0.0,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              padding: EdgeInsets.symmetric(horizontal: 8.0),
            ),
            child: Text(
              street['name'],
              style: GoogleFonts.inter(
                fontSize: 12.0,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),

    ];
  }
  
  List<Widget> _buildHorizontalButtons(Map<String, dynamic> street) {
    return [
            Row(
              children: [
                // View Panorama Button - responsive and no glow
                Expanded(
                  child: SizedBox(
                    height: 40.0,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            street['color'].withOpacity(0.9),
                            street['color'],
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                        // Removed glow effect - only subtle shadow for depth
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4.0,
                            offset: Offset(0.0, 2.0),
                            spreadRadius: 0.0,
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          print('🎬 Horizontal View button pressed for: ${street['name']}');
                          _openPanoramaView(street['name']);
                        },
                        icon: Icon(Icons.explore, size: 16.0),
                        label: Text(
                          street['name'],
                          style: GoogleFonts.inter(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          elevation: 0.0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                        ),
                      ),
                    ),
                  ),
                ),
          
              ],
            ),
    ];
  }


  Widget _buildPanoramaViewOverlay() {
    print('🏗️ Building panorama overlay...');
    if (_selectedStreet == null) {
      print('❌ No street selected, returning empty container');
      return Container();
    }
    
    final images = _street360Images[_selectedStreet]!;
    final currentImage = images[_currentImageIndex];
    
    // Debug information
    print('🏗️ Building panorama overlay:');
    print('  Selected street: $_selectedStreet');
    print('  Current image index: $_currentImageIndex');
    print('  Total images: ${images.length}');
    print('  Current image: $currentImage');
    
    return Material(
      color: Colors.black,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black,
        child: SafeArea(
          child: Column(
            children: [
              // Google Street View-like Header
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black87, Colors.black54],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        // Back button with street name
                        Row(
                          children: [
                            IconButton(
                              onPressed: _closePanoramaView,
                              icon: Icon(Icons.arrow_back, color: Colors.white, size: 24),
                              tooltip: 'Exit Walkthrough',
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$_selectedStreet',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Panorama Explorer',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        // Location indicator
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white30, width: 1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.location_on, color: Colors.white70, size: 16),
                              SizedBox(width: 8),
                              Text(
                                '${_currentImageIndex + 1} of ${images.length}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,

                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    // Progress Bar
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: (_currentImageIndex + 1) / images.length,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF1B5E20),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Immersive Panorama Viewer with phone-optimized fitting
              // Images now automatically fit phone screens while maintaining explorable panoramic viewing capability
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Stack(
                    children: [
                      // Main panorama image optimized for phone screens
                      // Uses dynamic fitting based on screen orientation and size
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        child: InteractiveViewer(
                          key: ValueKey('panorama_${_currentImageIndex}_${_selectedStreet}'),
                          transformationController: _transformationController,
                          minScale: _getOptimalZoomSettings(context)['minScale']!,
                          maxScale: _getOptimalZoomSettings(context)['maxScale']!,
                          constrained: false, // Allow full 360° exploration
                          boundaryMargin: EdgeInsets.all(50), // Generous margin for panoramic exploration
                          alignment: Alignment.center, // Center the image initially
                          child: Image.asset(
                            currentImage,
                            fit: _getOptimalImageFit(context), // Dynamic fitting based on orientation
                            filterQuality: FilterQuality.high,
                            alignment: Alignment.center, // Center the image content
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.error, color: Colors.red, size: 48),
                                    SizedBox(height: 16),
                                    Text(
                                      'Error loading image',
                                      style: TextStyle(color: Colors.white, fontSize: 16),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      currentImage.split('/').last,
                                      style: TextStyle(color: Colors.white70, fontSize: 12),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      
                      // Google Street View-style Navigation Arrows - Responsive positioning
                      // Left Arrow (Previous)
                      Positioned(
                        left: MediaQuery.of(context).size.width < 400 ? 8 : 16,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildNavigationArrow(
                            onPressed: _previousImage,
                            icon: Icons.chevron_left,
                            tooltip: 'Previous Location',
                            isEnabled: _currentImageIndex > 0,
                          ),
                        ),
                      ),
                      
                      // Right Arrow (Next)
                      Positioned(
                        right: MediaQuery.of(context).size.width < 400 ? 8 : 16,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildNavigationArrow(
                            onPressed: _nextImage,
                            icon: Icons.chevron_right,
                            tooltip: 'Next Location',
                            isEnabled: _currentImageIndex < images.length - 1,
                          ),
                        ),
                      ),
                      
                      // Zoom Controls - Bottom Right Corner
                      Positioned(
                        right: MediaQuery.of(context).size.width < 400 ? 8 : 16,
                        bottom: 100, // Position above the bottom controls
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
                      
                                            // Street Name Overlay (Center Top) - Responsive
                      Positioned(
                        top: 16,
                        left: 60, // Account for navigation arrows
                        right: 60,
                        child: Center(
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width - 140,
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: MediaQuery.of(context).size.width < 400 ? 12 : 16, 
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                            ),
                            child: Text(
                              '$_selectedStreet',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: MediaQuery.of(context).size.width < 400 ? 14 : 16,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                      
                      // Exploration Instructions Overlay (Top Center) - Only show initially
                      if (_showExplorationInstructions)
                        Positioned(
                          top: 80, // Position below header
                          left: 20,
                          right: 20,
                          child: Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                              ),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    _showExplorationInstructions = false;
                                  });
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.touch_app,
                                      color: Colors.white70,
                                      size: 18,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'Pinch to zoom • Drag to explore • Tap Reset to center',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Icon(
                                      Icons.close,
                                      color: Colors.white60,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      
                      
                    ],
                  ),
                ),
              ),
              
              // Google Street View-style Bottom Controls - Made compact and scrollable
              Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.4, // Limit to 40% of screen height
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black54, Colors.black87],
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                    // Street navigation info
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                          ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Location ${_currentImageIndex + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                            '$_selectedStreet',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 8),
                    
                    // Auto-navigation info - Made more compact
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.white70, size: 16),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Auto-navigation: Photos move automatically',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 8),
                    
                    // Exploration Tips - Made more compact
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Color(0xFF1B5E20).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Color(0xFF1B5E20).withOpacity(0.3), width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.explore, color: Color(0xFF1B5E20), size: 16),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Pinch to zoom • Drag to explore • Tap Reset to center',
                              style: TextStyle(
                                color: Color(0xFF1B5E20),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: 8),
                    
                    // Enhanced Navigation Controls - Responsive layout
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isNarrowScreen = constraints.maxWidth < 400;
                        
                        if (isNarrowScreen) {
                          return Column(
                            children: [
                              // First row: Previous and Next buttons
                              Row(
                                children: [
                                  _buildEnhancedNavButton(
                                    onPressed: _currentImageIndex > 0 ? _previousImage : null,
                                    icon: Icons.arrow_back,
                                    label: 'Previous',
                                    isEnabled: _currentImageIndex > 0,
                                  ),
                                  SizedBox(width: 8),
                                  _buildEnhancedNavButton(
                                    onPressed: _currentImageIndex < images.length - 1 ? _nextImage : null,
                                    icon: Icons.arrow_forward,
                                    label: 'Next',
                                    isEnabled: _currentImageIndex < images.length - 1,
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              // Second row: Auto-navigation toggle and position
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  // Auto-navigation Toggle
                                  Flexible(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: _isAutoNavigating ? Color(0xFF1B5E20) : Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                      ),
                                      child: InkWell(
                                        onTap: _toggleAutoNavigation,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                children: [
                                            Icon(
                                              _isAutoNavigating ? Icons.pause : Icons.play_arrow,
                                              color: _isAutoNavigating ? Colors.white : Colors.white70,
                                              size: 14,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              _isAutoNavigating ? 'Pause' : 'Play',
                                              style: TextStyle(
                                                color: _isAutoNavigating ? Colors.white : Colors.white70,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  // Reset View Button
                                  Flexible(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.orange.withOpacity(0.3), width: 1),
                                      ),
                                      child: InkWell(
                                        onTap: () {
                                          final initialScale = _getInitialScale(context);
                                          // Reset to centered position with initial scale
                                          final matrix = Matrix4.identity()
                                            ..translate(0.0, -0.2, 0.0) // Move up slightly to show center of panorama instead of top
                                            ..scale(initialScale);
                                          _transformationController?.value = matrix;
                                        },
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.center_focus_strong,
                                              color: Colors.orange,
                                              size: 14,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              'Reset',
                                              style: GoogleFonts.inter(
                                                fontSize: 12.0,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.orange,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  // Current Position Indicator
                                  Flexible(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                      ),
                                      child: Text(
                                        '${_currentImageIndex + 1}/${images.length}',
                                        style: TextStyle(
                color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                  ),
                ],
              ),
                            ],
                          );
                        } else {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Previous Button
                              _buildEnhancedNavButton(
                                onPressed: _currentImageIndex > 0 ? _previousImage : null,
                                icon: Icons.arrow_back,
                                label: 'Previous',
                                isEnabled: _currentImageIndex > 0,
                              ),
                              
                              // Auto-navigation Toggle
                              Flexible(
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4),
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: _isAutoNavigating ? Color(0xFF1B5E20) : Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                  ),
                                  child: InkWell(
                                    onTap: _toggleAutoNavigation,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _isAutoNavigating ? Icons.pause : Icons.play_arrow,
                                          color: _isAutoNavigating ? Colors.white : Colors.white70,
                                          size: 16,
                                        ),
                                        SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            _isAutoNavigating ? 'Pause' : 'Play',
                                            style: TextStyle(
                                              color: _isAutoNavigating ? Colors.white : Colors.white70,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Current Position Indicator
                              Flexible(
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4),
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                                  ),
                                  child: Text(
                                    '${_currentImageIndex + 1}/${images.length}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Reset View Button
                              Flexible(
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4),
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.orange.withOpacity(0.3), width: 1),
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      final initialScale = _getInitialScale(context);
                                      // Reset to centered position with initial scale
                                      final matrix = Matrix4.identity()
                                        ..translate(0.0, -0.2, 0.0) // Move up slightly to show center of panorama instead of top
                                        ..scale(initialScale);
                                      _transformationController?.value = matrix;
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.center_focus_strong,
                                          color: Colors.orange,
                                          size: 16,
                                        ),
                                        SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            'Reset',
                                            style: TextStyle(
                                              color: Colors.orange,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Next Button
                              _buildEnhancedNavButton(
                                onPressed: _currentImageIndex < images.length - 1 ? _nextImage : null,
                                icon: Icons.arrow_forward,
                                label: 'Next',
                                isEnabled: _currentImageIndex < images.length - 1,
                              ),
                            ],
                          );
                        }
                      },
                    ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildNavigationArrow({
    required VoidCallback onPressed,
    required IconData icon,
    required String tooltip,
    bool isEnabled = true,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = MediaQuery.of(context).size.width < 400;
        final buttonSize = isSmallScreen ? 40.0 : 50.0;
        final iconSize = isSmallScreen ? 20.0 : 24.0;
        final padding = isSmallScreen ? 8.0 : 12.0;
        
    return Container(
          width: buttonSize,
          height: buttonSize,
      decoration: BoxDecoration(
        color: isEnabled ? Colors.black.withOpacity(0.7) : Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(buttonSize / 2),
        border: Border.all(
          color: isEnabled ? Colors.white.withOpacity(0.3) : Colors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
                blurRadius: 6,
                offset: Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        onPressed: isEnabled ? onPressed : null,
        icon: Icon(
          icon, 
          color: isEnabled ? Colors.white : Colors.white.withOpacity(0.5), 
              size: iconSize,
        ),
        tooltip: tooltip,
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.all(padding),
        ),
      ),
        );
      },
    );
  }

  Widget _buildZoomButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String tooltip,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = MediaQuery.of(context).size.width < 400;
        final buttonSize = isSmallScreen ? 40.0 : 45.0;
        final iconSize = isSmallScreen ? 18.0 : 20.0;
        
        return Container(
          width: buttonSize,
          height: buttonSize,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(buttonSize / 2),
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
              borderRadius: BorderRadius.circular(buttonSize / 2),
              onTap: onPressed,
              child: Icon(
                icon,
                color: Colors.white,
                size: iconSize,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEnhancedNavButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    bool isEnabled = true,
  }) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallButton = constraints.maxWidth < 100;
            
            return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: isEnabled ? Color(0xFF1B5E20) : Colors.white.withOpacity(0.3),
                foregroundColor: Colors.white,
                elevation: isEnabled ? 2.0 : 0.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: isSmallButton ? 8.0 : 12.0,
                  horizontal: 8.0,
                ),
              ),
              child: isSmallButton
                  ? Icon(icon, size: 18.0)
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 16.0),
                        SizedBox(width: 4.0),
                        Flexible(
                          child: Text(
            label,
            style: GoogleFonts.inter(
                              fontSize: 12.0,
              fontWeight: FontWeight.w600,
            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}