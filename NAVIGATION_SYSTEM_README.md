# Cemetery Navigation System

This Flutter application provides a comprehensive navigation system for a cemetery with 360-degree photo navigation capabilities.

## Navigation Flow

### 1. Main Entry Form (`deceased_entry_form.dart`)
- Users enter the name of the deceased person they are searching for
- Choose which street to start navigation from:
  - **Right Street** - Navigate through sections 14-27
  - **Left Street** - Navigate through sections 1-13  
  - **Top Street** - Navigate through sections 28-36
  - **Main Gate** - Start from the main entrance and choose direction

### 2. Street Navigation Files

#### Right Street Start (`right_street_start.dart`)
- Displays 360-degree photos from the Right Street folder
- Navigate through 15 images (RS-IMG-1.jpg to RS-IMG-15.jpg)
- Access to sections 14-27
- Zoom, pan, and navigation controls

#### Left Street Start (`left_street_start.dart`)
- Displays 360-degree photos from the Left Street folder
- Navigate through 13 images (LS-IMG-1.insp to LS-IMG-13.insp)
- Access to sections 1-13
- Zoom, pan, and navigation controls

#### Top Street Start (`top_street_start.dart`)
- Displays 360-degree photos from the Top Street folder
- Navigate through 17 images (TS-IMG-1.insp to TS-IMG-17.insp)
- Access to sections 28-36
- Zoom, pan, and navigation controls

#### Main Gate Start (`main_gate_start.dart`)
- Displays 360-degree photos from the Main Gate folder
- Navigate through 16 images (BSS-IMG-1.jpg to BSS-IMG-16.jpg)
- Choose which street to navigate to:
  - Right Street
  - Left Street
  - Top Street

## Features

### Interactive Image Navigation
- **Zoom**: Pinch to zoom in/out (0.5x to 3.0x)
- **Pan**: Drag to move around the image
- **Reset**: Double-tap to reset view
- **Navigation**: Previous/Next buttons to cycle through images

### Section Navigation
- Grid-based section selection
- Direct navigation to specific cemetery sections
- Maintains deceased name context throughout navigation

### User Experience
- Clean, intuitive interface
- Consistent design across all navigation screens
- Responsive layout for different screen sizes
- Search context preservation (deceased name displayed in header)

## File Structure

```
lib/
├── formnavigation/
│   ├── deceased_entry_form.dart      # Main entry point
│   └── formnavigation_model.dart     # Data model
├── right_street_navigation/
│   ├── right_street_start.dart       # Right street navigation
│   └── [existing nav files 14-27]
├── left_street_navigation/
│   ├── left_street_start.dart        # Left street navigation
│   └── [existing nav files 1-13]
├── top_navigation_street/
│   ├── top_street_start.dart         # Top street navigation
│   └── [existing nav files 28-36]
└── main_gate_navigation/
    └── main_gate_start.dart          # Main gate navigation
```

## Image Assets

The system uses the following image folders:
- **Right Street**: `assets/images/Right_Street/` (RS-IMG-1.jpg to RS-IMG-15.jpg)
- **Left Street**: `assets/images/Left_Street/` (LS-IMG-1.insp to LS-IMG-13.insp)
- **Top Street**: `assets/images/Top_Street/` (TS-IMG-1.insp to TS-IMG-17.insp)
- **Main Gate**: `assets/images/Main_Gate/` (BSS-IMG-1.jpg to BSS-IMG-16.jpg)

## Usage

1. **Start Navigation**: Navigate to `DeceasedEntryForm`
2. **Enter Deceased Name**: Fill in the name field
3. **Select Starting Street**: Choose from the four options
4. **Navigate Images**: Use the controls to explore 360-degree views
5. **Select Section**: Choose a specific section to navigate to
6. **Continue Navigation**: Navigate through existing section files

## Dependencies

- Flutter
- google_fonts
- go_router
- provider
- firebase_auth
- cloud_firestore

## Notes

- All navigation files maintain the deceased name context
- Images are loaded from the assets folder
- The system integrates with existing navigation files
- Responsive design works on various screen sizes
- Zoom and pan functionality provides detailed exploration of cemetery areas
