import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'redirection_page_model.dart';
export 'redirection_page_model.dart';

class RedirectionPageWidget extends StatefulWidget {
  const RedirectionPageWidget({super.key});

  static String routeName = 'RedirectionPage';
  static String routePath = '/redirectionPage';

  @override
  State<RedirectionPageWidget> createState() => _RedirectionPageWidgetState();
}

class _RedirectionPageWidgetState extends State<RedirectionPageWidget> {
  late RedirectionPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RedirectionPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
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
      ),
    );
  }
}
