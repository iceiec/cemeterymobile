import 'package:flutter/material.dart';
import '../formnavigation/formnavigation_widget.dart';

class ComprehensiveNavigationHub extends StatefulWidget {
  const ComprehensiveNavigationHub({Key? key}) : super(key: key);

  static String routeName = 'comprehensive-navigation-hub';
  static String routePath = '/comprehensive-navigation-hub';

  @override
  _ComprehensiveNavigationHubState createState() => _ComprehensiveNavigationHubState();
}

class _ComprehensiveNavigationHubState extends State<ComprehensiveNavigationHub> {
  @override
  Widget build(BuildContext context) {
    // Redirect to FormnavigationWidget
    return FormnavigationWidget();
  }
}