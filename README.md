# Daily Health Tracker

A Flutter app for tracking daily health activities with Google Sign-In, graphs, lazy-loaded logs, and a reminder timer.

## Features Implemented
- Google Sign-In authentication
- Dashboard with user profile and quick stats
- 7-day steps graph using fl_chart
- Infinite scroll activity logs from REST API (JSONPlaceholder / ReqRes)
- 10-minute countdown timer with pause/resume & visual warnings
- Simple UI animations (fade-in, scale)
- MVC architecture with GetX (state, routing, DI)


## Setup Instructions
1. Clone the repo: `git clone <your-repo-url>`
2. Install dependencies: `flutter pub get`
3. For Google Sign-In:
   - Add your SHA-1/SHA-256 to Firebase/Google Cloud
   - Place `google-services.json` in `android/app/`
   - Update `serverClientId` in `main.dart`
4. Run: `flutter run`

## Known Limitations / Notes
- Mock data used for graph (can be replaced with real API)
- API may require User-Agent header for jsonplaceholder in some environments
- Tested on Android (physical device recommended)

## Tech Stack
- Flutter 3.x
- GetX (state management & routing)
- fl_chart
- http
- google_sign_in ^7.x

Submitted by: Abhishek