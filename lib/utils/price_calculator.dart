import 'app_constants.dart';

class PriceCalculator {
  static double calculatePrice({
    required String pickup,
    String? destination,
    double? distanceKm,
  }) {
    double basePrice = AppConstants.basePrice;
    
    if (destination != null && destination.isNotEmpty) {
      // If distance is provided, use it for calculation
      if (distanceKm != null && distanceKm > 0) {
        basePrice += distanceKm * AppConstants.pricePerKm;
      } else {
        // Estimate distance based on pickup/destination (simplified)
        basePrice += AppConstants.pricePerKm * 5; // Assume 5km average
      }
    }
    
    // Ensure minimum price
    return basePrice < AppConstants.minimumPrice 
        ? AppConstants.minimumPrice 
        : basePrice;
  }

  static String formatPrice(double price) {
    return '${price.toStringAsFixed(0)} UZS';
  }
}
