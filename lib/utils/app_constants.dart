class AppConstants {
  // App Info
  static const String appName = 'STREETTAXI';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String ordersCollection = 'orders';
  static const String driversCollection = 'drivers';
  
  // Order Status
  static const String orderStatusSearching = 'searching';
  static const String orderStatusAccepted = 'accepted';
  static const String orderStatusInProgress = 'in_progress';
  static const String orderStatusFinished = 'finished';
  static const String orderStatusCancelled = 'cancelled';
  
  // Shared Preferences Keys
  static const String userPhoneKey = 'user_phone';
  static const String userNameKey = 'user_name';
  static const String userIdKey = 'user_id';
  static const String lastPickupKey = 'last_pickup';
  
  // Notification Types
  static const String notificationDriverAccepted = 'driver_accepted';
  static const String notificationDriverCancelled = 'driver_cancelled';
  static const String notificationRideFinished = 'ride_finished';
  
  // Price Calculation
  static const double basePrice = 15000.0; // Base price in UZS
  static const double pricePerKm = 2000.0; // Price per kilometer in UZS
  static const double minimumPrice = 10000.0; // Minimum price in UZS
}
