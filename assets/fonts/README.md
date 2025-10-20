# Fonts Directory

This directory contains custom font assets for the CarRent Pro app.

## Custom Fonts

The app uses two custom fonts:
- Roboto (Regular and Bold)
- Poppins (Regular and Bold)

## Adding Custom Fonts

1. Download the font files (.ttf or .otf)
2. Place them in this directory
3. Update the pubspec.yaml file with the correct font paths
4. Use the fonts in your code with the fontFamily property

## Font Files Required

- Roboto-Regular.ttf
- Roboto-Bold.ttf
- Poppins-Regular.ttf
- Poppins-Bold.ttf

## Usage in Code

```dart
Text(
  'Hello World',
  style: TextStyle(
    fontFamily: 'Roboto',
    fontWeight: FontWeight.bold,
  ),
)
```
