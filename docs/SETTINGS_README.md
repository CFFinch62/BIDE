# BIDE Settings System

The BIDE (Basic Interpreted Development Environment) now includes a comprehensive settings system that allows you to customize the appearance of both the code editor and output console.

## Features

### Customizable Settings
- **Font Family**: Choose from any installed system font
- **Font Size**: Adjustable from 6 to 72 points
- **Background Color**: Custom background colors for editor and output areas
- **Text Color**: Custom text colors for editor and output areas

### Separate Configuration
The settings system provides separate configuration for:
- **Code Editor**: Where you write your BASIC code
- **Output Console**: Where program output is displayed

## How to Use

### Accessing Settings
1. Open BIDE
2. Go to **Settings** → **Preferences** (or press `Ctrl+,`)
3. Use the tabs to configure **Code Editor** and **Output Console** separately
4. Click **OK** to apply and save changes

### Settings Storage
- Settings are stored in a local JSON file named `bide_settings.json`
- The file is created in the same directory as the application
- Settings persist between application sessions
- You can backup or share settings by copying the JSON file

### Default Settings
```json
{
    "editor": {
        "font_family": "Courier New",
        "font_size": 10,
        "background_color": "#1E1E1E",
        "text_color": "#FFFFFF"
    },
    "output": {
        "font_family": "Courier New",
        "font_size": 10,
        "background_color": "#1E1E1E",
        "text_color": "#90EE90"
    }
}
```

### Resetting Settings
Use the **Reset to Defaults** button in the settings dialog to restore all settings to their original values.

## Technical Details

### Architecture
- `SettingsManager`: Handles JSON file operations and settings management
- `SettingsDialog`: Provides the user interface for configuring settings
- `ColorButton`: Custom widget for color selection
- Settings are applied immediately when the dialog is accepted

### File Location
The settings file (`bide_settings.json`) is created in the same directory where you run BIDE. This ensures your settings are portable with your project.

### Error Handling
- If the settings file is corrupted, the application falls back to default settings
- Failed save operations display error messages to the user
- Missing settings keys are automatically filled with default values

## Color Recommendations

### Dark Themes
- **Background**: `#1E1E1E` (dark gray)
- **Text**: `#FFFFFF` (white) or `#F0F0F0` (light gray)
- **Output**: `#90EE90` (light green) or `#00FF00` (bright green)

### Light Themes  
- **Background**: `#FFFFFF` (white) or `#F5F5F5` (light gray)
- **Text**: `#000000` (black) or `#333333` (dark gray)
- **Output**: `#006600` (dark green) or `#0000FF` (blue)

### High Contrast
- **Background**: `#000000` (black) or `#FFFFFF` (white)
- **Text**: `#FFFFFF` (white) or `#000000` (black)
- **Output**: `#FFFF00` (yellow) or `#00FFFF` (cyan) 