# Check-In Logger App

A Flutter application for logging check-ins to places users visit or plan to visit, with Firebase authentication and location tracking.

## Features

### ✅ Implemented Features

1. **Firebase Authentication**
   - Email/password registration and login
   - Automatic session management
   - Logout functionality

2. **Check-In Management**
   - Create check-ins with title and description
   - View list of all check-ins
   - View detailed information for each check-in
   - Delete check-ins

3. **Location Services**
   - **Option A**: Auto-detect current GPS location
   - **Option B**: Manually enter an address
   - Reverse geocoding (coordinates → address)
   - Forward geocoding (address → coordinates)
   - Location permissions handling

4. **User Interface**
   - Login/Register screen with validation
   - Check-In List screen with real-time updates
   - Add Check-In screen with dual location options
   - Check-In Details screen with full information
   - Clean Material Design 3 UI

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase configuration
├── models/
│   └── checkin.dart                   # CheckIn data model
├── services/
│   ├── auth_service.dart              # Firebase authentication
│   └── location_service.dart          # Location & geocoding
└── screens/
    ├── login_screen.dart              # Login/Register UI
    ├── checkin_list_screen.dart       # List of check-ins
    ├── add_checkin_screen.dart        # Add new check-in
    └── checkin_detail_screen.dart     # View check-in details
```

## How to Use

### 1. Register/Login
- Open the app to see the Login screen
- Enter email and password
- Tap "Register" to create a new account or "Login" to sign in
- Email format validation and password requirements (min 6 characters)

### 2. View Check-Ins
- After login, you'll see the "My Check-Ins" screen
- Shows all your check-ins ordered by creation date
- Tap any item to view details
- Tap the logout icon to sign out

### 3. Add a Check-In
- Tap the "+" floating action button
- Fill in:
  - **Title**: Name of the place (e.g., "Client Meeting", "Gym")
  - **Note**: Description or notes about the visit
  - **Location** (choose one):
    - **Option A**: Tap "Use My Current Location" for GPS
    - **Option B**: Enter address manually (e.g., "Tahrir Square, Cairo")
- Selected location shows address and coordinates
- Tap "Save Check-In" to store

### 4. View Details
- Tap any check-in from the list
- View complete information:
  - Title
  - Note
  - Address
  - GPS coordinates
  - Creation timestamp
- Tap delete icon to remove

## Firestore Data Structure

```
users/
  {userId}/
    checkins/
      {checkinId}/
        - title: String
        - note: String
        - latitude: double
        - longitude: double
        - address: String
        - createdAt: Timestamp
```

## Dependencies

```yaml
dependencies:
  firebase_core: 2.32.0
  firebase_auth: ^4.2.5
  cloud_firestore: ^4.5.0
  permission_handler: ^12.0.1
  geolocator: ^14.0.2
  geocoding: ^2.0.5
  sensors_plus: ^6.0.1
```

## Permissions

### Android
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.INTERNET" />
```

### iOS
Add to `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs access to location to log check-ins.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>This app needs access to location to log check-ins.</string>
```

## Running the App

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the app**:
   ```bash
   flutter run
   ```

## Error Handling

- **Authentication errors**: Invalid credentials, weak passwords
- **Location permission**: Denied or permanently denied
- **Geocoding errors**: Invalid addresses, network issues
- **Form validation**: Required fields, email format
- **Firestore errors**: Network issues, permission errors

## Technical Highlights

- **Clean Architecture**: Separation of models, services, and UI
- **State Management**: StatefulWidget with setState
- **Real-time Updates**: StreamBuilder for Firestore
- **Async Operations**: Proper async/await usage
- **Error Handling**: Try-catch blocks with user feedback
- **Form Validation**: Built-in Flutter validators
- **Navigation**: MaterialPageRoute with proper stack management

## Future Enhancements

- Search and filter check-ins
- Edit existing check-ins
- Map view of check-ins
- Photo attachments
- Share check-ins
- Categories/tags
- Offline support
- Export data
