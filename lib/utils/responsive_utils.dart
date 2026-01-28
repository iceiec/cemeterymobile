import 'package:flutter/material.dart';

class ResponsiveUtils {
  // Breakpoints for different screen sizes
  static const double mobileBreakpoint = 480;
  static const double tabletBreakpoint = 768;
  static const double desktopBreakpoint = 1024;
  static const double largeDesktopBreakpoint = 1440;

  // Get screen size category
  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileBreakpoint) {
      return ScreenSize.mobile;
    } else if (width < tabletBreakpoint) {
      return ScreenSize.tablet;
    } else if (width < desktopBreakpoint) {
      return ScreenSize.desktop;
    } else {
      return ScreenSize.largeDesktop;
    }
  }

  // Get responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    double padding;
    
    switch (screenSize) {
      case ScreenSize.mobile:
        padding = mobile ?? 16.0;
        break;
      case ScreenSize.tablet:
        padding = tablet ?? 24.0;
        break;
      case ScreenSize.desktop:
        padding = desktop ?? 32.0;
        break;
      case ScreenSize.largeDesktop:
        padding = largeDesktop ?? 40.0;
        break;
    }
    
    return EdgeInsets.all(padding);
  }

  // Get responsive padding with EdgeInsetsDirectional
  static EdgeInsetsDirectional getResponsivePaddingDirectional(BuildContext context, {
    EdgeInsetsDirectional? mobile,
    EdgeInsetsDirectional? tablet,
    EdgeInsetsDirectional? desktop,
    EdgeInsetsDirectional? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? EdgeInsetsDirectional.all(16.0);
      case ScreenSize.tablet:
        return tablet ?? EdgeInsetsDirectional.all(24.0);
      case ScreenSize.desktop:
        return desktop ?? EdgeInsetsDirectional.all(32.0);
      case ScreenSize.largeDesktop:
        return largeDesktop ?? EdgeInsetsDirectional.all(40.0);
    }
  }

  // Get responsive font size
  static double getResponsiveFontSize(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? 14.0;
      case ScreenSize.tablet:
        return tablet ?? 16.0;
      case ScreenSize.desktop:
        return desktop ?? 18.0;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? 20.0;
    }
  }

  // Get responsive width
  static double getResponsiveWidth(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? 100.0;
      case ScreenSize.tablet:
        return tablet ?? 120.0;
      case ScreenSize.desktop:
        return desktop ?? 140.0;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? 160.0;
    }
  }

  // Get responsive height
  static double getResponsiveHeight(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? 100.0;
      case ScreenSize.tablet:
        return tablet ?? 120.0;
      case ScreenSize.desktop:
        return desktop ?? 140.0;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? 160.0;
    }
  }

  // Check if screen is mobile
  static bool isMobile(BuildContext context) {
    return getScreenSize(context) == ScreenSize.mobile;
  }

  // Check if screen is tablet
  static bool isTablet(BuildContext context) {
    return getScreenSize(context) == ScreenSize.tablet;
  }

  // Check if screen is desktop
  static bool isDesktop(BuildContext context) {
    return getScreenSize(context) == ScreenSize.desktop;
  }

  // Check if screen is large desktop
  static bool isLargeDesktop(BuildContext context) {
    return getScreenSize(context) == ScreenSize.largeDesktop;
  }

  // Get responsive column count for grid layouts
  static int getResponsiveColumnCount(BuildContext context) {
    final screenSize = getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.mobile:
        return 1;
      case ScreenSize.tablet:
        return 2;
      case ScreenSize.desktop:
        return 3;
      case ScreenSize.largeDesktop:
        return 4;
    }
  }

  // Get responsive spacing
  static double getResponsiveSpacing(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? 8.0;
      case ScreenSize.tablet:
        return tablet ?? 12.0;
      case ScreenSize.desktop:
        return desktop ?? 16.0;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? 20.0;
    }
  }

  // Get responsive border radius
  static double getResponsiveBorderRadius(BuildContext context, {
    double? mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    final screenSize = getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile ?? 8.0;
      case ScreenSize.tablet:
        return tablet ?? 12.0;
      case ScreenSize.desktop:
        return desktop ?? 16.0;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? 20.0;
    }
  }

  // Get responsive max width for content
  static double getResponsiveMaxWidth(BuildContext context) {
    final screenSize = getScreenSize(context);
    final screenWidth = MediaQuery.of(context).size.width;
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return screenWidth;
      case ScreenSize.tablet:
        return screenWidth * 0.8;
      case ScreenSize.desktop:
        return screenWidth * 0.6;
      case ScreenSize.largeDesktop:
        return screenWidth * 0.5;
    }
  }
}

enum ScreenSize {
  mobile,
  tablet,
  desktop,
  largeDesktop,
}

// Responsive widget that adapts to screen size
class ResponsiveWidget extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? largeDesktop;

  const ResponsiveWidget({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.largeDesktop,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenSize = ResponsiveUtils.getScreenSize(context);
    
    switch (screenSize) {
      case ScreenSize.mobile:
        return mobile;
      case ScreenSize.tablet:
        return tablet ?? mobile;
      case ScreenSize.desktop:
        return desktop ?? tablet ?? mobile;
      case ScreenSize.largeDesktop:
        return largeDesktop ?? desktop ?? tablet ?? mobile;
    }
  }
}

// Responsive container with adaptive padding and constraints
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? maxWidth;
  final Alignment? alignment;

  const ResponsiveContainer({
    Key? key,
    required this.child,
    this.padding,
    this.maxWidth,
    this.alignment,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? ResponsiveUtils.getResponsiveMaxWidth(context),
      ),
      padding: padding ?? ResponsiveUtils.getResponsivePadding(context),
      alignment: alignment,
      child: child,
    );
  }
}
