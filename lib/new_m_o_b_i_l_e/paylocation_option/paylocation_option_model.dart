import '/backend/backend.dart';
import '/components/info_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'paylocation_option_widget.dart' show PaylocationOptionWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class PaylocationOptionModel extends FlutterFlowModel<PaylocationOptionWidget> {
  ///  Local state fields for this page.

  ContractRecord? contract;

  String? input;

  String? applicant;

  List<String> dec = [];
  void addToDec(String item) => dec.add(item);
  void removeFromDec(String item) => dec.remove(item);
  void removeAtIndexFromDec(int index) => dec.removeAt(index);
  void insertAtIndexInDec(int index, String item) => dec.insert(index, item);
  void updateDecAtIndex(int index, Function(String) updateFn) =>
      dec[index] = updateFn(dec[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
