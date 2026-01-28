import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'formnavigation_model.dart';
import '../flutter_flow/flutter_flow_theme.dart';
import '../left_street_navigation/left_street_start.dart';
import '../right_street_navigation/right_street_start.dart';
import '../top_navigation_street/top_street_start.dart';
import '../main_gate_navigation/main_gate_start.dart';

export 'formnavigation_model.dart';

class DeceasedEntryForm extends StatefulWidget {
  const DeceasedEntryForm({Key? key}) : super(key: key);

  @override
  _DeceasedEntryFormState createState() => _DeceasedEntryFormState();
}

class _DeceasedEntryFormState extends State<DeceasedEntryForm> {
  late FormnavigationModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _deceasedNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  String? _selectedStreet;
  
  // Street options
  final List<Map<String, dynamic>> _streetOptions = [
    {
      'name': 'Right Street',
      'description': 'Navigate through the right side of the cemetery',
      'icon': Icons.turn_right,
      'color': Colors.blue,
      'route': '/right-street-start',
    },
    {
      'name': 'Left Street',
      'description': 'Navigate through the left side of the cemetery',
      'icon': Icons.turn_left,
      'color': Colors.green,
      'route': '/left-street-start',
    },
    {
      'name': 'Top Street',
      'description': 'Navigate through the top section of the cemetery',
      'icon': Icons.keyboard_arrow_up,
      'color': Colors.orange,
      'route': '/top-street-start',
    },
    {
      'name': 'Main Gate',
      'description': 'Start from the main entrance of the cemetery',
      'icon': Icons.door_front_door,
      'color': Colors.red,
      'route': '/main-gate-start',
    },
  ];

  @override
  void initState() {
    super.initState();
    _model = FormnavigationModel();
  }

  @override
  void dispose() {
    _deceasedNameController.dispose();
    super.dispose();
  }

  void _navigateToStreet(String route, String streetName) {
    if (_formKey.currentState!.validate()) {
      // Store the deceased name in the model or pass it to the next screen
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
            'Cemetery Navigation',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'Lexend Deca',
              color: Colors.white,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 2,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    'Enter Deceased Information',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'Lexend Deca',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Please enter the name of the deceased to begin navigation',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Lexend Deca',
                      color: FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                  SizedBox(height: 32),
                  
                  // Deceased Name Input
                  TextFormField(
                    controller: _deceasedNameController,
                    decoration: InputDecoration(
                      labelText: 'Deceased Name',
                      hintText: 'Enter the full name',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the deceased name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 32),
                  
                  // Street Selection Header
                  Text(
                    'Select Starting Street',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Lexend Deca',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Choose which street you would like to start navigation from:',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Lexend Deca',
                      color: FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                  SizedBox(height: 24),
                  
                  // Street Options Grid
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: _streetOptions.length,
                      itemBuilder: (context, index) {
                        final street = _streetOptions[index];
                        return _buildStreetOption(street, index);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStreetOption(Map<String, dynamic> street, int index) {
    return GestureDetector(
      onTap: () => _navigateToStreet(street['route'], street['name']),
      child: Container(
        decoration: BoxDecoration(
          color: street['color'].withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: street['color'].withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
              Text(
                street['description'],
                style: FlutterFlowTheme.of(context).bodySmall.override(
                  fontFamily: 'Lexend Deca',
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
