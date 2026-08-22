# Movilsurtitelas

A new Flutter project.

## Getting Started

This project is a mobile application for SurtiTelas built with Flutter.

## Tech Stack

- Flutter SDK 3.10.8
- Dart
- flutter_bloc for state management
- get_it for dependency injection
- provider for global state
- http for API calls
- google_sign_in for authentication
- shared_preferences for local storage
- fl_chart for charts
- geolocator for location
- image_picker for camera
- signature for digital signatures
- permission_handler for permissions
- share_plus for sharing
- url_launcher for external URLs

## Project Structure

- `lib/core/` - Core services, DI, configuration
- `lib/data/` - Data sources, models, repositories, mock data
- `lib/domain/` - Entities, repository contracts, use cases
- `lib/models/` - Additional domain models
- `lib/presentation/` - Pages, BLoCs, widgets
- `lib/providers/` - Global state with ChangeNotifier
- `lib/utils/` - Formatters, validators, themes

## Multi-Role Support

The app supports multiple roles:
- Admin
- Asesor
- Bodeguero
- Repartidor
- Cliente

## Documentation

See the `TECNOLOGIAS_PROYECTO_*.md` files for detailed documentation about the backend, frontend, and mobile technologies used.