class NavigationDataService {
  // Get all available routes and their information
  static Map<String, Map<String, dynamic>> getAllRoutes() {
    return {
      // Main Navigation Routes
      'comprehensive-navigation-hub': {
        'name': 'Comprehensive Navigation Hub',
        'path': '/comprehensive-navigation-hub',
        'description': 'Main navigation hub for cemetery exploration',
        'category': 'Navigation',
        'features': ['Street Selection', 'Section Overview', 'Deceased Search']
      },
      'right-street-start': {
        'name': 'Right Street Start',
        'path': '/right-street-start',
        'description': 'Navigate through sections 14-27 with 15 panoramic views',
        'category': 'Navigation',
        'sections': '14-27',
        'imageCount': 15,
        'features': ['Panoramic Views', 'Section Navigation']
      },
      'left-street-start': {
        'name': 'Left Street Start', 
        'path': '/left-street-start',
        'description': 'Navigate through sections 1-13 with 13 panoramic views',
        'category': 'Navigation',
        'sections': '1-13',
        'imageCount': 13,
        'features': ['Panoramic Views', 'Section Navigation']
      },
      'top-street-start': {
        'name': 'Top Street Start',
        'path': '/top-street-start', 
        'description': 'Navigate through sections 28-36 with 17 panoramic views',
        'category': 'Navigation',
        'sections': '28-36',
        'imageCount': 17,
        'features': ['Panoramic Views', 'Section Navigation']
      },
      'main-gate-start': {
        'name': 'Main Gate Start',
        'path': '/main-gate-start',
        'description': 'Central hub with 16 panoramic views and street selection',
        'category': 'Navigation',
        'sections': 'Central Hub',
        'imageCount': 16,
        'features': ['Central Hub', 'Street Selection', 'Panoramic Views']
      },

      // Individual Section Routes (1-36)
      ..._getSectionRoutes(),

      // Authentication Routes
      'eme': {
        'name': 'Welcome Page',
        'path': '/eme',
        'description': 'App welcome and landing page',
        'category': 'Authentication'
      },
      'login-signup-page': {
        'name': 'Login/Signup Page',
        'path': '/login-signup-page',
        'description': 'User authentication page',
        'category': 'Authentication'
      },
      'signup': {
        'name': 'Sign Up',
        'path': '/signup',
        'description': 'User registration page',
        'category': 'Authentication'
      },
      'newsignin': {
        'name': 'Sign In',
        'path': '/newsignin',
        'description': 'User login page',
        'category': 'Authentication'
      },
      'forgotpassword': {
        'name': 'Forgot Password',
        'path': '/forgotpassword',
        'description': 'Password recovery page',
        'category': 'Authentication'
      },

      // Dashboard Routes
      'newdashboard': {
        'name': 'Dashboard',
        'path': '/newdashboard',
        'description': 'Main user dashboard',
        'category': 'Dashboard'
      },
      'home-page': {
        'name': 'Home Page',
        'path': '/home-page',
        'description': 'User home page',
        'category': 'Dashboard'
      },

      // Profile Routes
      'profile': {
        'name': 'Profile',
        'path': '/profile',
        'description': 'User profile page',
        'category': 'Profile'
      },
      'newprofile': {
        'name': 'New Profile',
        'path': '/newprofile',
        'description': 'Enhanced user profile page',
        'category': 'Profile'
      },
      'editprofileform': {
        'name': 'Edit Profile',
        'path': '/editprofileform',
        'description': 'Edit user profile information',
        'category': 'Profile'
      },

      // Contract Management Routes
      'view-all-contracts': {
        'name': 'View All Contracts',
        'path': '/view-all-contracts',
        'description': 'View all cemetery contracts',
        'category': 'Contracts'
      },
      'register-deceased': {
        'name': 'Register Deceased',
        'path': '/register-deceased',
        'description': 'Register a new deceased person',
        'category': 'Contracts'
      },
      'register-beneficiary': {
        'name': 'Register Beneficiary',
        'path': '/register-beneficiary',
        'description': 'Add beneficiary to contract',
        'category': 'Contracts'
      },

      // Payment Routes
      'recent-transaction': {
        'name': 'Recent Transactions',
        'path': '/recent-transaction',
        'description': 'View recent payment transactions',
        'category': 'Payments'
      },
      'search-transaction': {
        'name': 'Search Transactions',
        'path': '/search-transaction',
        'description': 'Search for specific transactions',
        'category': 'Payments'
      },
      'payment': {
        'name': 'Payment',
        'path': '/payment',
        'description': 'Make a payment',
        'category': 'Payments'
      },
      'paylocation-option': {
        'name': 'Payment Location Options',
        'path': '/paylocation-option',
        'description': 'Choose payment location',
        'category': 'Payments'
      },

      // Renewal Routes
      'renewal-page': {
        'name': 'Renewal Page',
        'path': '/renewal-page',
        'description': 'Contract renewal page',
        'category': 'Renewals'
      },
      'renewlocation-option': {
        'name': 'Renewal Location Options',
        'path': '/renewlocation-option',
        'description': 'Choose renewal location',
        'category': 'Renewals'
      },

      // AI Chat Routes
      'ai-chat': {
        'name': 'AI Chat',
        'path': '/ai-chat',
        'description': 'AI-powered chat support',
        'category': 'Support'
      },
      'ai-chat-page': {
        'name': 'AI Chat Page',
        'path': '/ai-chat-page',
        'description': 'Enhanced AI chat interface',
        'category': 'Support'
      },

      // Utility Routes
      'notifications': {
        'name': 'Notifications',
        'path': '/notifications',
        'description': 'App notifications',
        'category': 'Utilities'
      },
      'verification-response': {
        'name': 'Verification Response',
        'path': '/verification-response',
        'description': 'Email verification response',
        'category': 'Utilities'
      }
    };
  }

  // Get section-specific routes (1-36)
  static Map<String, Map<String, dynamic>> _getSectionRoutes() {
    final sectionRoutes = <String, Map<String, dynamic>>{};
    
    for (int i = 1; i <= 36; i++) {
      String routeName = 'nav$i';
      String sectionName = 'Section $i';
      String category = _getSectionCategory(i);
      
      sectionRoutes[routeName] = {
        'name': sectionName,
        'path': '/nav$i',
        'description': 'Navigate to $sectionName in the cemetery',
        'category': category,
        'sectionNumber': i,
        'features': ['Section Navigation', 'Panoramic Views']
      };
    }
    
    return sectionRoutes;
  }

  // Categorize sections by street
  static String _getSectionCategory(int sectionNumber) {
    if (sectionNumber >= 1 && sectionNumber <= 13) {
      return 'Left Street';
    } else if (sectionNumber >= 14 && sectionNumber <= 27) {
      return 'Right Street';
    } else if (sectionNumber >= 28 && sectionNumber <= 36) {
      return 'Top Street';
    } else {
      return 'Unknown';
    }
  }

  // Get routes by category
  static Map<String, Map<String, dynamic>> getRoutesByCategory(String category) {
    final allRoutes = getAllRoutes();
    return Map.fromEntries(
      allRoutes.entries.where((entry) => entry.value['category'] == category)
    );
  }

  // Get navigation routes only
  static Map<String, Map<String, dynamic>> getNavigationRoutes() {
    return getRoutesByCategory('Navigation');
  }

  // Get street information
  static Map<String, Map<String, dynamic>> getStreetInfo() {
    return {
      'Right Street': {
        'sections': '14-27',
        'sectionCount': 14,
        'imageCount': 15,
        'route': '/right-street-start',
        'description': 'Navigate through the right side of the cemetery',
        'features': ['Panoramic Views', 'Section Navigation', 'Interactive Maps']
      },
      'Left Street': {
        'sections': '1-13',
        'sectionCount': 13,
        'imageCount': 13,
        'route': '/left-street-start',
        'description': 'Navigate through the left side of the cemetery',
        'features': ['Panoramic Views', 'Section Navigation', 'Interactive Maps']
      },
      'Top Street': {
        'sections': '28-36',
        'sectionCount': 9,
        'imageCount': 17,
        'route': '/top-street-start',
        'description': 'Navigate through the top section of the cemetery',
        'features': ['Panoramic Views', 'Section Navigation', 'Interactive Maps']
      },
      'Main Gate': {
        'sections': 'Central Hub',
        'sectionCount': 0,
        'imageCount': 16,
        'route': '/main-gate-start',
        'description': 'Central entrance with access to all streets',
        'features': ['Central Hub', 'Street Selection', 'Panoramic Views']
      }
    };
  }

  // Get total statistics
  static Map<String, dynamic> getNavigationStats() {
    return {
      'totalSections': 36,
      'totalImages': 61,
      'totalStreets': 4,
      'rightStreetSections': 14,
      'leftStreetSections': 13,
      'topStreetSections': 9,
      'mainGateImages': 16
    };
  }

  // Search routes by name or description
  static List<Map<String, dynamic>> searchRoutes(String query) {
    final allRoutes = getAllRoutes();
    final results = <Map<String, dynamic>>[];
    
    final lowercaseQuery = query.toLowerCase();
    
    for (final entry in allRoutes.entries) {
      final route = entry.value;
      if (route['name'].toString().toLowerCase().contains(lowercaseQuery) ||
          route['description'].toString().toLowerCase().contains(lowercaseQuery) ||
          route['category'].toString().toLowerCase().contains(lowercaseQuery)) {
        results.add({
          'routeName': entry.key,
          ...route
        });
      }
    }
    
    return results;
  }
}
