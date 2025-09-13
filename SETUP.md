# StreetTaxi - Passenger App Setup Guide

## 🚀 Quick Start

### 1. Prerequisites
- Flutter SDK (3.9.2 or higher)
- Android Studio / Xcode for mobile development
- Firebase project setup

### 2. Firebase Setup

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create a new project named "StreetTaxi"
   - Enable Authentication and Firestore Database

2. **Configure Authentication**
   - Go to Authentication > Sign-in method
   - Enable "Phone" provider
   - Add your app's SHA-1 fingerprint (for Android)

3. **Configure Firestore Database**
   - Go to Firestore Database
   - Create database in production mode
   - Set up security rules (see below)

4. **Update Firebase Configuration**
   - Replace placeholder values in `lib/firebase_options.dart` with your actual Firebase config
   - Download `google-services.json` for Android and `GoogleService-Info.plist` for iOS
   - Place them in the appropriate platform folders

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

## 🔧 Configuration

### Firebase Security Rules

Add these rules to your Firestore database:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Orders - users can read/write their own orders
    match /orders/{orderId} {
      allow read, write: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         request.auth.uid == resource.data.driverId);
    }
    
    // Drivers collection (for admin use)
    match /drivers/{driverId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Android Configuration

1. Add permissions to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CALL_PHONE" />
```

2. Add notification icon in `android/app/src/main/res/drawable/` (create a white icon)

### iOS Configuration

1. Add permissions to `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>This app needs location access to find nearby pickup locations</string>
<key>NSCameraUsageDescription</key>
<string>This app needs camera access for profile photos</string>
```

## 📱 Features Implemented

### ✅ Core Features
- [x] Splash screen with STREETTAXI branding
- [x] Phone number authentication with OTP
- [x] User profile setup
- [x] Home screen with "Call Taxi" button
- [x] Order creation with pickup/destination
- [x] Real-time order status tracking
- [x] Order history
- [x] Push notifications
- [x] Location services integration

### 🎨 UI/UX
- [x] Yellow (#FFD500) and black brand colors
- [x] Bold, easy-to-read typography
- [x] Big, easy-to-tap buttons
- [x] Minimal steps for ordering (2-3 taps max)
- [x] Responsive design

### 🔔 Notifications
- [x] Driver accepts order
- [x] Driver cancels order
- [x] Ride finished
- [x] Local notifications for foreground messages

## 🗄️ Data Model

The app uses the following Firebase collections:

### Users Collection
```json
{
  "users": {
    "userId123": {
      "id": "userId123",
      "name": "John Doe",
      "phone": "+998991112233",
      "lastPickup": "Tashkent, Amir Temur St.",
      "createdAt": 1694489383,
      "updatedAt": 1694489383
    }
  }
}
```

### Orders Collection
```json
{
  "orders": {
    "orderId123": {
      "id": "orderId123",
      "userId": "userId123",
      "pickup": "Tashkent, Amir Temur St.",
      "destination": "Magic City",
      "notes": "Need big trunk",
      "status": "searching",
      "driverId": "driverId456",
      "driverName": "Ahmad Karimov",
      "carPlate": "01A123AA",
      "carModel": "Chevrolet Cobalt",
      "price": 25000,
      "createdAt": 1694489383,
      "updatedAt": 1694489383
    }
  }
}
```

## 🚧 Next Steps for Production

1. **Admin Panel**: Create a web admin panel for managing orders and drivers
2. **Driver App**: Build a separate driver app for order management
3. **Payment Integration**: Add payment processing
4. **Real-time Tracking**: Implement live location tracking
5. **Maps Integration**: Add Google Maps for better location selection
6. **Rating System**: Add driver and passenger rating system
7. **Multi-language Support**: Add localization for different languages

## 🐛 Troubleshooting

### Common Issues

1. **Firebase Authentication not working**
   - Check if phone authentication is enabled in Firebase Console
   - Verify SHA-1 fingerprint is added for Android
   - Ensure proper Firebase configuration

2. **Location not working**
   - Check location permissions in device settings
   - Verify location services are enabled

3. **Notifications not received**
   - Check notification permissions
   - Verify FCM token is generated correctly

4. **Build errors**
   - Run `flutter clean` and `flutter pub get`
   - Check Flutter and Dart SDK versions
   - Verify all dependencies are compatible

## 📞 Support

For technical support or questions, please contact the development team.

---

**StreetTaxi** - Fast & Reliable Taxi Service
