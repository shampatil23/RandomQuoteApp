# Random Quote Generator

A beautiful Flutter application that displays inspiring random quotes with smooth fade animations.

## Features

- **Random Quote Display**: Shows a random inspirational quote from a curated collection of 15 quotes
- **Smooth Animations**: Beautiful fade transitions when switching between quotes
- **Modern UI**: Clean, minimal design with gradient background and elegant typography
- **Responsive Design**: Works perfectly on both Android and iOS devices
- **One-Tap Quote Generation**: Simple "New Quote" button to get a new random quote

## Screenshots

The app features:
- A stunning gradient background (blue to purple)
- Centered quote display with elegant typography
- Quote icon for visual appeal
- Author attribution for each quote
- Full-width "New Quote" button at the bottom

## Quotes Collection

The app includes inspiring quotes from famous personalities including:
- Steve Jobs
- Eleanor Roosevelt
- Winston Churchill
- Walt Disney
- Albert Einstein
- And many more!

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android/iOS device or emulator

### Installation

1. Clone this repository:
```bash
git clone <repository-url>
cd task2
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Running Tests

To run the widget tests:
```bash
flutter test
```

## Project Structure

```
lib/
├── main.dart          # Main application entry point and UI
test/
├── widget_test.dart   # Widget tests for the app
```

## Technical Details

- **Framework**: Flutter
- **Language**: Dart
- **Architecture**: StatefulWidget with animation controller
- **Animation**: FadeTransition with custom AnimationController
- **State Management**: Built-in setState for simple state management
- **UI Components**: Material Design components with custom styling

## Code Highlights

- **Quote Model**: Simple data class to represent quotes with text and author
- **Animation System**: Smooth fade in/out transitions using AnimationController
- **Random Generation**: Ensures no consecutive duplicate quotes
- **Responsive Layout**: Adapts to different screen sizes
- **Clean Architecture**: Well-organized code with proper separation of concerns

## Contributing

Feel free to contribute to this project by:
- Adding more quotes to the collection
- Improving the UI design
- Adding new animation effects
- Enhancing the app with additional features

## License

This project is open source and available under the MIT License.
