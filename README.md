# Architectural choices and the reasoning behind third party packages

## Architecture Overview

This Flutter workout app follows a layered Clean Architecture approach, promoting clear separation of concerns and maintainability:

lib/
│
├── data/                 # Data layer: models and local storage implementation
│   ├── models/           # Plain Dart models: Workout, Exercise, WorkoutSet
│   └── repositories/     # Repository implementations using shared_preferences
│
├── domain/               # Business logic layer
│   └── bloc/             # BLoC classes handling app state and events
│       ├── workout_list_bloc/
│       └── edit_workout_bloc/
│
├── presentation/         # UI layer
│   ├── screens/          # Top-level UI screens (Workout List, Edit Workout)
│   ├── widgets/          # Reusable UI components
│   └── styles/           # Centralized styling (colors, text styles)
│
├── utils/                # Helper functions and constants


# State Management

I use flutter_bloc as the core state management solution:

BLoC offers a predictable state flow using Events and States, and works well for medium to large apps. It allows to isolate business logic in the domain/bloc/ layer, keeping widgets clean and reactive.

edit_workout_bloc: Handles adding/removing/updating workout sets.

workout_list_bloc: Handles retrieving and displaying all workouts.

# Third-Party Packages

flutter_bloc - Manages application state using the BLoC pattern
shared_preferences - Lightweight local storage to save workouts between app launches
uuid - Generates unique IDs for workouts
google_fonts - Integrates custom fonts easily for enhanced UI
flutter_svg - Displays SVG images for crisp, scalable icons
flutter_slidable - Adds swipe-to-delete actions in the workout list
dropdown_button2 - More customizable dropdowns, used for selecting workout types, etc.
intl - Handles date formatting (e.g., showing workout dates nicely)


# magic-workout
