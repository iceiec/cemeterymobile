import '/flutter_flow/flutter_flow_util.dart';
import '/backend/backend.dart';
import 'package:flutter/material.dart';
import 'register_deceased_widget.dart' show RegisterDeceasedWidget;

class RegisterDeceasedModel extends FlutterFlowModel<RegisterDeceasedWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<ContractRecord> simpleSearchResults = [];
  List<ContractRecord> allContracts = [];
  String searchQuery = '';
  
  // Filter state
  String selectedFilter = 'All'; // 'All', 'Registered', 'Unregistered'

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
