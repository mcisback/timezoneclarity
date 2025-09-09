# Timezone Clarity

A Flutter desktop application for comparing timezones and finding optimal meeting times.

## Features

- **Dual Timezone Selection**: Choose your local timezone and a remote timezone to compare
- **Visual Time Comparison**: See at a glance which hours work for both timezones
- **Waking Hours Logic**: Green indicates times when both locations are typically awake (07:00-23:59)
- **Auto-detection**: Attempts to detect your current timezone automatically
- **Desktop Optimized**: Built specifically for desktop use with a clean, professional interface

## How to Use

1. **Select Your Timezone**: Use the left dropdown to select your current timezone (defaults to detected location)
2. **Select Comparison Timezone**: Use the right dropdown to select the timezone you want to compare with
3. **View Results**: The table below shows all 24 hours of the day:
   - **Green rows**: Both locations are in waking hours - good for meetings!
   - **Red rows**: At least one location is likely sleeping - avoid scheduling meetings

## Example

If you're in Cancún, Mexico and need to schedule a meeting with someone in Rome, Italy:
- Select "Cancún, Mexico" on the left
- Select "Rome, Italy" on the right
- Green hours show when both of you are likely awake and available

## Running the App

1. Make sure you have Flutter installed with desktop support enabled
2. Run `flutter pub get` to install dependencies
3. Run `flutter run -d macos` (or `-d windows`/`-d linux` depending on your platform)

## Dependencies

- `timezone`: For accurate timezone calculations
- `intl`: For time formatting
- Flutter's built-in Material Design components
