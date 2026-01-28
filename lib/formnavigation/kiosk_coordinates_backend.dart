import 'comprehensive_tomb_database.dart';

/// Backend service for managing kiosk coordinates in the cemetery
/// Handles MG1 GREEN and RG2 GREEN section coordinates with pixel positions
class KioskCoordinatesBackend {
  // Private constructor to prevent instantiation
  KioskCoordinatesBackend._();

  /// Complete kiosk coordinates database for MG1 GREEN and RG2 GREEN sections
  static final Map<String, List<Map<String, dynamic>>> _kioskCoordinates = {
    'MG1 GREEN': [
      {'id': 'MG1 GREEN 1', 'x': 5960, 'y': 11970, 'section': 'MG1 GREEN', 'lot': 1},
      {'id': 'MG1 GREEN 2', 'x': 5960, 'y': 11577, 'section': 'MG1 GREEN', 'lot': 2},
      {'id': 'MG1 GREEN 3', 'x': 5960, 'y': 11168, 'section': 'MG1 GREEN', 'lot': 3},
      {'id': 'MG1 GREEN 4', 'x': 5960, 'y': 10890, 'section': 'MG1 GREEN', 'lot': 4},
      {'id': 'MG1 GREEN 5', 'x': 5960, 'y': 10510, 'section': 'MG1 GREEN', 'lot': 5},
      {'id': 'MG1 GREEN 6', 'x': 5960, 'y': 10328, 'section': 'MG1 GREEN', 'lot': 6},
      {'id': 'MG1 GREEN 7', 'x': 5960, 'y': 9980, 'section': 'MG1 GREEN', 'lot': 7},
      {'id': 'MG1 GREEN 8', 'x': 5960, 'y': 9640, 'section': 'MG1 GREEN', 'lot': 8},
      {'id': 'MG1 GREEN 9', 'x': 5960, 'y': 9360, 'section': 'MG1 GREEN', 'lot': 9},
      {'id': 'MG1 GREEN 10', 'x': 5960, 'y': 9011, 'section': 'MG1 GREEN', 'lot': 10},
      {'id': 'MG1 GREEN 11', 'x': 5960, 'y': 8010, 'section': 'MG1 GREEN', 'lot': 11},
      {'id': 'MG1 GREEN 12', 'x': 5960, 'y': 7671, 'section': 'MG1 GREEN', 'lot': 12},
    ],
    'RG2 GREEN': [
      {'id': 'RG2 GREEN 13', 'x': 6320, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 13},
      {'id': 'RG2 GREEN 14', 'x': 6680, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 14},
      {'id': 'RG2 GREEN 15', 'x': 6931, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 15},
      {'id': 'RG2 GREEN 16', 'x': 7185, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 16},
      {'id': 'RG2 GREEN 17', 'x': 7441, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 17},
      {'id': 'RG2 GREEN 18', 'x': 7720, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 18},
      {'id': 'RG2 GREEN 19', 'x': 7965, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 19},
      {'id': 'RG2 GREEN 20', 'x': 8219, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 20},
      {'id': 'RG2 GREEN 21', 'x': 8485, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 21},
      {'id': 'RG2 GREEN 22', 'x': 8755, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 22},
      {'id': 'RG2 GREEN 23', 'x': 9030, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 23},
      {'id': 'RG2 GREEN 24', 'x': 9316, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 24},
      {'id': 'RG2 GREEN 25', 'x': 9595, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 25},
      {'id': 'RG2 GREEN 26', 'x': 9871, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 26},
      {'id': 'RG2 GREEN 27', 'x': 10151, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 27},
      {'id': 'RG2 GREEN 28', 'x': 10430, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 28},
      {'id': 'RG2 GREEN 29', 'x': 10707, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 29},
      {'id': 'RG2 GREEN 30', 'x': 11200, 'y': 7550, 'section': 'RG2 GREEN', 'lot': 30},
    ],
    'LS BLUE': [
      {'id': 'LS BLUE 1', 'x': 250, 'y': 7450, 'section': 'LS BLUE', 'lot': 1},
      {'id': 'LS BLUE 2', 'x': 650, 'y': 7450, 'section': 'LS BLUE', 'lot': 2},
      {'id': 'LS BLUE 3', 'x': 1010, 'y': 7450, 'section': 'LS BLUE', 'lot': 3},
      {'id': 'LS BLUE 4', 'x': 1255, 'y': 7450, 'section': 'LS BLUE', 'lot': 4},
      {'id': 'LS BLUE 5', 'x': 1496, 'y': 7450, 'section': 'LS BLUE', 'lot': 5},
      {'id': 'LS BLUE 6', 'x': 1746, 'y': 7450, 'section': 'LS BLUE', 'lot': 6},
      {'id': 'LS BLUE 7', 'x': 1994, 'y': 7450, 'section': 'LS BLUE', 'lot': 7},
      {'id': 'LS BLUE 8', 'x': 2300, 'y': 7450, 'section': 'LS BLUE', 'lot': 8},
      {'id': 'LS BLUE 9', 'x': 2605, 'y': 7450, 'section': 'LS BLUE', 'lot': 9},
      {'id': 'LS BLUE 10', 'x': 2850, 'y': 7450, 'section': 'LS BLUE', 'lot': 10},
      {'id': 'LS BLUE 11', 'x': 3100, 'y': 7450, 'section': 'LS BLUE', 'lot': 11},
      {'id': 'LS BLUE 12', 'x': 3387, 'y': 7450, 'section': 'LS BLUE', 'lot': 12},
      {'id': 'LS BLUE 13', 'x': 3634, 'y': 7450, 'section': 'LS BLUE', 'lot': 13},
      {'id': 'LS BLUE 14', 'x': 3880, 'y': 7450, 'section': 'LS BLUE', 'lot': 14},
      {'id': 'LS BLUE 15', 'x': 4230, 'y': 7450, 'section': 'LS BLUE', 'lot': 15},
      {'id': 'LS BLUE 16', 'x': 4574, 'y': 7450, 'section': 'LS BLUE', 'lot': 16},
      {'id': 'LS BLUE 17', 'x': 4880, 'y': 7450, 'section': 'LS BLUE', 'lot': 17},
      {'id': 'LS BLUE 18', 'x': 5180, 'y': 7450, 'section': 'LS BLUE', 'lot': 18},
    ],
    'MG1 BLUE': [
      {'id': 'MG1 BLUE 19', 'x': 5438, 'y': 7650, 'section': 'MG1 BLUE', 'lot': 19},
      {'id': 'MG1 BLUE 20', 'x': 5440, 'y': 7920, 'section': 'MG1 BLUE', 'lot': 20},
      {'id': 'MG1 BLUE 21', 'x': 5440, 'y': 8170, 'section': 'MG1 BLUE', 'lot': 21},
      {'id': 'MG1 BLUE 22', 'x': 5440, 'y': 8420, 'section': 'MG1 BLUE', 'lot': 22},
      {'id': 'MG1 BLUE 23', 'x': 5440, 'y': 8680, 'section': 'MG1 BLUE', 'lot': 23},
      {'id': 'MG1 BLUE 24', 'x': 5440, 'y': 8940, 'section': 'MG1 BLUE', 'lot': 24},
      {'id': 'MG1 BLUE 25', 'x': 5440, 'y': 9220, 'section': 'MG1 BLUE', 'lot': 25},
      {'id': 'MG1 BLUE 26', 'x': 5440, 'y': 9490, 'section': 'MG1 BLUE', 'lot': 26},
      {'id': 'MG1 BLUE 27', 'x': 5440, 'y': 9760, 'section': 'MG1 BLUE', 'lot': 27},
      {'id': 'MG1 BLUE 28', 'x': 5440, 'y': 10031, 'section': 'MG1 BLUE', 'lot': 28},
      {'id': 'MG1 BLUE 29', 'x': 5440, 'y': 10300, 'section': 'MG1 BLUE', 'lot': 29},
      {'id': 'MG1 BLUE 30', 'x': 5440, 'y': 10560, 'section': 'MG1 BLUE', 'lot': 30},
      {'id': 'MG1 BLUE 31', 'x': 5440, 'y': 10830, 'section': 'MG1 BLUE', 'lot': 31},
      {'id': 'MG1 BLUE 32', 'x': 5440, 'y': 11110, 'section': 'MG1 BLUE', 'lot': 32},
      {'id': 'MG1 BLUE 33', 'x': 5440, 'y': 11360, 'section': 'MG1 BLUE', 'lot': 33},
      {'id': 'MG1 BLUE 34', 'x': 5440, 'y': 11616, 'section': 'MG1 BLUE', 'lot': 34},
      {'id': 'MG1 BLUE 35', 'x': 5440, 'y': 11870, 'section': 'MG1 BLUE', 'lot': 35},
      {'id': 'MG1 BLUE 36', 'x': 5440, 'y': 12130, 'section': 'MG1 BLUE', 'lot': 36},
      {'id': 'MG1 BLUE 37', 'x': 5440, 'y': 12380, 'section': 'MG1 BLUE', 'lot': 37},
    ],
    'TS YELLOW': [
      {'id': 'TS YELLOW 1', 'x': 5400, 'y': 1000, 'section': 'TS YELLOW', 'lot': 1},
      {'id': 'TS YELLOW 2', 'x': 5400, 'y': 1300, 'section': 'TS YELLOW', 'lot': 2},
      {'id': 'TS YELLOW 3', 'x': 5400, 'y': 1600, 'section': 'TS YELLOW', 'lot': 3},
      {'id': 'TS YELLOW 4', 'x': 5400, 'y': 1900, 'section': 'TS YELLOW', 'lot': 4},
      {'id': 'TS YELLOW 5', 'x': 5400, 'y': 2200, 'section': 'TS YELLOW', 'lot': 5},
      {'id': 'TS YELLOW 6', 'x': 5400, 'y': 2500, 'section': 'TS YELLOW', 'lot': 6},
      {'id': 'TS YELLOW 7', 'x': 5400, 'y': 2800, 'section': 'TS YELLOW', 'lot': 7},
      {'id': 'TS YELLOW 8', 'x': 5400, 'y': 3100, 'section': 'TS YELLOW', 'lot': 8},
      {'id': 'TS YELLOW 9', 'x': 5400, 'y': 3400, 'section': 'TS YELLOW', 'lot': 9},
      {'id': 'TS YELLOW 10', 'x': 5400, 'y': 3700, 'section': 'TS YELLOW', 'lot': 10},
      {'id': 'TS YELLOW 11', 'x': 5400, 'y': 4000, 'section': 'TS YELLOW', 'lot': 11},
      {'id': 'TS YELLOW 12', 'x': 5400, 'y': 4300, 'section': 'TS YELLOW', 'lot': 12},
      {'id': 'TS YELLOW 13', 'x': 5400, 'y': 4600, 'section': 'TS YELLOW', 'lot': 13},
      {'id': 'TS YELLOW 14', 'x': 5400, 'y': 4900, 'section': 'TS YELLOW', 'lot': 14},
      {'id': 'TS YELLOW 15', 'x': 5400, 'y': 5200, 'section': 'TS YELLOW', 'lot': 15},
      {'id': 'TS YELLOW 16', 'x': 5400, 'y': 5500, 'section': 'TS YELLOW', 'lot': 16},
      {'id': 'TS YELLOW 17', 'x': 5400, 'y': 5800, 'section': 'TS YELLOW', 'lot': 17},
      {'id': 'TS YELLOW 18', 'x': 5400, 'y': 6100, 'section': 'TS YELLOW', 'lot': 18},
      {'id': 'TS YELLOW 19', 'x': 5400, 'y': 6400, 'section': 'TS YELLOW', 'lot': 19},
      {'id': 'TS YELLOW 20', 'x': 5400, 'y': 6700, 'section': 'TS YELLOW', 'lot': 20},
      {'id': 'TS YELLOW 21', 'x': 5400, 'y': 7000, 'section': 'TS YELLOW', 'lot': 21},
      {'id': 'TS YELLOW 22', 'x': 5400, 'y': 7300, 'section': 'TS YELLOW', 'lot': 22},
    ],
    'LS YELLOW': [
      {'id': 'LS YELLOW 23', 'x': 5400, 'y': 7300, 'section': 'LS YELLOW', 'lot': 23},
      {'id': 'LS YELLOW 24', 'x': 5150, 'y': 7300, 'section': 'LS YELLOW', 'lot': 24},
      {'id': 'LS YELLOW 25', 'x': 4900, 'y': 7300, 'section': 'LS YELLOW', 'lot': 25},
      {'id': 'LS YELLOW 26', 'x': 4650, 'y': 7300, 'section': 'LS YELLOW', 'lot': 26},
      {'id': 'LS YELLOW 27', 'x': 4400, 'y': 7300, 'section': 'LS YELLOW', 'lot': 27},
      {'id': 'LS YELLOW 28', 'x': 4150, 'y': 7300, 'section': 'LS YELLOW', 'lot': 28},
      {'id': 'LS YELLOW 29', 'x': 3900, 'y': 7300, 'section': 'LS YELLOW', 'lot': 29},
      {'id': 'LS YELLOW 30', 'x': 3400, 'y': 7300, 'section': 'LS YELLOW', 'lot': 30},
      {'id': 'LS YELLOW 31', 'x': 3100, 'y': 7300, 'section': 'LS YELLOW', 'lot': 31},
      {'id': 'LS YELLOW 32', 'x': 2700, 'y': 7300, 'section': 'LS YELLOW', 'lot': 32},
      {'id': 'LS YELLOW 33', 'x': 2400, 'y': 7300, 'section': 'LS YELLOW', 'lot': 33},
      {'id': 'LS YELLOW 34', 'x': 2200, 'y': 7300, 'section': 'LS YELLOW', 'lot': 34},
      {'id': 'LS YELLOW 35', 'x': 2000, 'y': 7300, 'section': 'LS YELLOW', 'lot': 35},
      {'id': 'LS YELLOW 36', 'x': 1700, 'y': 7300, 'section': 'LS YELLOW', 'lot': 36},
      {'id': 'LS YELLOW 37', 'x': 1200, 'y': 7300, 'section': 'LS YELLOW', 'lot': 37},
      {'id': 'LS YELLOW 38', 'x': 800, 'y': 7300, 'section': 'LS YELLOW', 'lot': 38},
      {'id': 'LS YELLOW 39', 'x': 600, 'y': 7300, 'section': 'LS YELLOW', 'lot': 39},
      {'id': 'LS YELLOW 40', 'x': 200, 'y': 7300, 'section': 'LS YELLOW', 'lot': 40},
    ],
    'RG2 ORANGE': [
      {'id': 'RG2 ORANGE 1', 'x': 111111111, 'y': 7300, 'section': 'RG2 ORANGE', 'lot': 1},
      {'id': 'RG2 ORANGE 2', 'x': 6680, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 2},
      {'id': 'RG2 ORANGE 3', 'x': 6931, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 3},
      {'id': 'RG2 ORANGE 4', 'x': 7185, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 4},
      {'id': 'RG2 ORANGE 5', 'x': 7441, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 5},
      {'id': 'RG2 ORANGE 6', 'x': 7720, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 6},
      {'id': 'RG2 ORANGE 7', 'x': 7965, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 7},
      {'id': 'RG2 ORANGE 8', 'x': 8219, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 8},
      {'id': 'RG2 ORANGE 9', 'x': 8485, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 9},
      {'id': 'RG2 ORANGE 10', 'x': 8755, 'y': 8500, 'section': 'RG2 ORANGE', 'lot': 10},
    ],
    'TS ORANGE': [
      {'id': 'TS ORANGE 11', 'x': 800, 'y': 1500, 'section': 'TS ORANGE', 'lot': 11},
      {'id': 'TS ORANGE 12', 'x': 2200, 'y': 1500, 'section': 'TS ORANGE', 'lot': 12},
      {'id': 'TS ORANGE 13', 'x': 2400, 'y': 1500, 'section': 'TS ORANGE', 'lot': 13},
      {'id': 'TS ORANGE 14', 'x': 2600, 'y': 1500, 'section': 'TS ORANGE', 'lot': 14},
      {'id': 'TS ORANGE 15', 'x': 2800, 'y': 1500, 'section': 'TS ORANGE', 'lot': 15},
      {'id': 'TS ORANGE 16', 'x': 3000, 'y': 1500, 'section': 'TS ORANGE', 'lot': 16},
      {'id': 'TS ORANGE 17', 'x': 3200, 'y': 1500, 'section': 'TS ORANGE', 'lot': 17},
      {'id': 'TS ORANGE 18', 'x': 3400, 'y': 1500, 'section': 'TS ORANGE', 'lot': 18},
      {'id': 'TS ORANGE 19', 'x': 3600, 'y': 1500, 'section': 'TS ORANGE', 'lot': 19},
      {'id': 'TS ORANGE 20', 'x': 3800, 'y': 1500, 'section': 'TS ORANGE', 'lot': 20},
      {'id': 'TS ORANGE 21', 'x': 4000, 'y': 1500, 'section': 'TS ORANGE', 'lot': 21},
      {'id': 'TS ORANGE 22', 'x': 4200, 'y': 1500, 'section': 'TS ORANGE', 'lot': 22},
      {'id': 'TS ORANGE 23', 'x': 4400, 'y': 1500, 'section': 'TS ORANGE', 'lot': 23},
      {'id': 'TS ORANGE 24', 'x': 4600, 'y': 1500, 'section': 'TS ORANGE', 'lot': 24},
      {'id': 'TS ORANGE 25', 'x': 4800, 'y': 1500, 'section': 'TS ORANGE', 'lot': 25},
      {'id': 'TS ORANGE 26', 'x': 5000, 'y': 1500, 'section': 'TS ORANGE', 'lot': 26},
      {'id': 'TS ORANGE 27', 'x': 5200, 'y': 1500, 'section': 'TS ORANGE', 'lot': 27},
    ],
  };

  /// Get all kiosk coordinates
  static Map<String, List<Map<String, dynamic>>> getAllKioskCoordinates() {
    return Map.from(_kioskCoordinates);
  }

  /// Get kiosk coordinates for a specific section
  static List<Map<String, dynamic>> getKioskCoordinatesForSection(String section) {
    return List.from(_kioskCoordinates[section] ?? []);
  }

  /// Get a specific kiosk by ID
  static Map<String, dynamic>? getKioskById(String id) {
    for (final section in _kioskCoordinates.values) {
      for (final kiosk in section) {
        if (kiosk['id'] == id) {
          return Map.from(kiosk);
        }
      }
    }
    return null;
  }

  /// Search kiosk coordinates by query
  static List<Map<String, dynamic>> searchKioskCoordinates(String query) {
    if (query.trim().isEmpty) {
      return [];
    }

    final searchLower = query.toLowerCase();
    final results = <Map<String, dynamic>>[];

    // First search through tomb database for deceased names
    final tombResults = ComprehensiveTombDatabase.searchTombs(query);
    for (final tomb in tombResults) {
      final section = tomb['section'] as String;
      final lot = tomb['lot'] as int;
      final side = tomb['side'] as String;
      
      // Map tomb section/side to kiosk section
      String kioskSection = '';
      if (section == 'MG1' && side == 'GREEN') {
        kioskSection = 'MG1 GREEN';
      } else if (section == 'RG2' && side == 'GREEN') {
        kioskSection = 'RG2 GREEN';
      } else if (section == 'RG2' && side == 'ORANGE') {
        kioskSection = 'RG2 ORANGE';
      } else if (section == 'LS' && side == 'BLUE') {
        kioskSection = 'LS BLUE';
      } else if (section == 'MG1' && side == 'BLUE') {
        kioskSection = 'MG1 BLUE';
      } else if (section == 'TS' && side == 'YELLOW') {
        kioskSection = 'TS YELLOW';
      } else if (section == 'TS' && side == 'ORANGE') {
        kioskSection = 'TS ORANGE';
      } else if (section == 'LS' && side == 'YELLOW') {
        kioskSection = 'LS YELLOW';
      }
      
      if (kioskSection.isNotEmpty) {
        final kiosk = getKioskByLot(lot);
        if (kiosk != null) {
          results.add({
            'id': kiosk['id'],
            'x': kiosk['x'],
            'y': kiosk['y'],
            'section': kiosk['section'],
            'lot': kiosk['lot'],
            'type': 'kiosk',
            'deceasedName': tomb['name'],
            'birthDate': tomb['birthDate'],
            'deathDate': tomb['deathDate'],
            'tombLocation': tomb['location'],
          });
        }
      }
    }

    // Also search through kiosk IDs and section names
    _kioskCoordinates.forEach((section, coordinates) {
      for (final kiosk in coordinates) {
        if (kiosk['id'].toString().toLowerCase().contains(searchLower) ||
            section.toLowerCase().contains(searchLower) ||
            kiosk['section'].toString().toLowerCase().contains(searchLower)) {
          
          // Check if this kiosk is already in results from tomb search
          bool alreadyExists = results.any((result) => 
            result['id'] == kiosk['id']);
          
          if (!alreadyExists) {
            results.add({
              'id': kiosk['id'],
              'x': kiosk['x'],
              'y': kiosk['y'],
              'section': kiosk['section'],
              'lot': kiosk['lot'],
              'type': 'kiosk',
            });
          }
        }
      }
    });

    return results;
  }

  /// Get kiosk coordinates by lot number
  static Map<String, dynamic>? getKioskByLot(int lotNumber) {
    for (final section in _kioskCoordinates.values) {
      for (final kiosk in section) {
        if (kiosk['lot'] == lotNumber) {
          return Map.from(kiosk);
        }
      }
    }
    return null;
  }

  /// Get all kiosk IDs for a specific section
  static List<String> getKioskIdsForSection(String section) {
    final coordinates = _kioskCoordinates[section] ?? [];
    return coordinates.map((kiosk) => kiosk['id'] as String).toList();
  }

  /// Get the total number of kiosks in a section
  static int getKioskCountForSection(String section) {
    return _kioskCoordinates[section]?.length ?? 0;
  }

  /// Get all available sections
  static List<String> getAllSections() {
    return _kioskCoordinates.keys.toList();
  }

  /// Get the street name associated with a kiosk section
  static String getStreetFromKioskSection(String section) {
    switch (section) {
      case 'MG1 GREEN':
        return 'Main Gate'; // MG1 GREEN is part of Main Gate area
      case 'RG2 GREEN':
        return 'Right Street'; // RG2 GREEN is part of Right Street area
      case 'RG2 ORANGE':
        return 'Right Street'; // RG2 ORANGE is part of Right Street area
      case 'LS BLUE':
        return 'Left Street'; // LS BLUE is part of Left Street area
      case 'MG1 BLUE':
        return 'Main Gate'; // MG1 BLUE is part of Main Gate area
      case 'TS YELLOW':
        return 'Top Street'; // TS YELLOW is part of Top Street area
      case 'TS ORANGE':
        return 'Top Street'; // TS ORANGE is part of Top Street area
      case 'LS YELLOW':
        return 'Left Street'; // LS YELLOW is part of Left Street area
      default:
        return 'Main Gate'; // Default fallback
    }
  }

  /// Convert pixel coordinates to relative coordinates (0.0 to 1.0)
  /// Based on the cemetery map dimensions
  static Map<String, double> convertToRelativeCoordinates(int x, int y, {
    int mapWidth = 12000, // Approximate map width in pixels
    int mapHeight = 13000, // Approximate map height in pixels
    int offsetX = 0, // Global X offset in pixels
    int offsetY = 0, // Global Y offset in pixels
  }) {
    return {
      'x': ((x + offsetX) / mapWidth).clamp(0.0, 1.0),
      'y': ((y + offsetY) / mapHeight).clamp(0.0, 1.0),
    };
  }

  /// Get kiosk coordinates with relative positioning for UI display
  static Map<String, dynamic> getKioskWithRelativeCoordinates(String id) {
    final kiosk = getKioskById(id);
    if (kiosk == null) return {};

    final relative = convertToRelativeCoordinates(kiosk['x'], kiosk['y']);
    return {
      ...kiosk,
      'relativeX': relative['x'],
      'relativeY': relative['y'],
    };
  }

  /// Get all kiosks with relative coordinates for a section
  static List<Map<String, dynamic>> getKiosksWithRelativeCoordinatesForSection(String section) {
    final kiosks = getKioskCoordinatesForSection(section);
    return kiosks.map((kiosk) => getKioskWithRelativeCoordinates(kiosk['id'])).toList();
  }

  /// Search kiosks by lot number range
  static List<Map<String, dynamic>> searchKiosksByLotRange(int startLot, int endLot) {
    final results = <Map<String, dynamic>>[];
    
    for (final section in _kioskCoordinates.values) {
      for (final kiosk in section) {
        final lot = kiosk['lot'] as int;
        if (lot >= startLot && lot <= endLot) {
          results.add(Map.from(kiosk));
        }
      }
    }
    
    return results;
  }

  /// Get kiosk statistics
  static Map<String, dynamic> getKioskStatistics() {
    int totalKiosks = 0;
    final sectionCounts = <String, int>{};
    
    _kioskCoordinates.forEach((section, coordinates) {
      sectionCounts[section] = coordinates.length;
      totalKiosks += coordinates.length;
    });
    
    return {
      'totalKiosks': totalKiosks,
      'sectionCounts': sectionCounts,
      'sections': _kioskCoordinates.keys.toList(),
    };
  }
}
