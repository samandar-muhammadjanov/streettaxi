import '../models/user_model.dart';
import '../models/order_model.dart';

class StaticDataService {
  // Static user data
  static final UserModel _currentUser = UserModel(
    id: 'user_001',
    name: 'Samandar',
    phone: '+998 90 123 4567',
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
    updatedAt: DateTime.now(),
    lastPickup: 'Tashkent City, Chilonzor',
  );

  // Static orders data
  static final List<OrderModel> _orders = [
    OrderModel(
      id: 'order_001',
      userId: 'user_001',
      pickupLocation: 'Tashkent City, Chilonzor',
      dropoffLocation: 'Amir Temur Square, Tashkent',
      pickupLat: 41.2995,
      pickupLng: 69.2401,
      dropoffLat: 41.3111,
      dropoffLng: 69.2797,
      status: OrderStatus.completed,
      fare: 15000.0,
      distance: 5.2,
      duration: 15,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      completedAt: DateTime.now().subtract(const Duration(days: 2, hours: 1)),
    ),
    OrderModel(
      id: 'order_002',
      userId: 'user_001',
      pickupLocation: 'Navoi Street, Tashkent',
      dropoffLocation: 'Tashkent International Airport',
      pickupLat: 41.3156,
      pickupLng: 69.2401,
      dropoffLat: 41.2577,
      dropoffLng: 69.2817,
      status: OrderStatus.inProgress,
      fare: 25000.0,
      distance: 12.8,
      duration: 25,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    OrderModel(
      id: 'order_003',
      userId: 'user_001',
      pickupLocation: 'Chorsu Bazaar, Tashkent',
      dropoffLocation: 'Tashkent City Mall',
      pickupLat: 41.3256,
      pickupLng: 69.2401,
      dropoffLat: 41.2995,
      dropoffLng: 69.2401,
      status: OrderStatus.pending,
      fare: 8000.0,
      distance: 3.1,
      duration: 10,
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
  ];

  // Get current user
  UserModel get currentUser => _currentUser;

  // Get all orders for current user
  List<OrderModel> get orders => _orders;

  // Get order by ID
  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Get orders by status
  List<OrderModel> getOrdersByStatus(OrderStatus status) {
    return _orders.where((order) => order.status == status).toList();
  }

  // Create new order
  OrderModel createOrder({
    required String pickupLocation,
    required String dropoffLocation,
    required double pickupLat,
    required double pickupLng,
    required double dropoffLat,
    required double dropoffLng,
  }) {
    final order = OrderModel(
      id: 'order_${DateTime.now().millisecondsSinceEpoch}',
      userId: _currentUser.id,
      pickupLocation: pickupLocation,
      dropoffLocation: dropoffLocation,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      dropoffLat: dropoffLat,
      dropoffLng: dropoffLng,
      status: OrderStatus.pending,
      fare: _calculateFare(pickupLat, pickupLng, dropoffLat, dropoffLng),
      distance: _calculateDistance(pickupLat, pickupLng, dropoffLat, dropoffLng),
      duration: _calculateDuration(pickupLat, pickupLng, dropoffLat, dropoffLng),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _orders.insert(0, order); // Add to beginning of list
    return order;
  }

  // Update order status
  void updateOrderStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(
        status: status,
        updatedAt: DateTime.now(),
        completedAt: status == OrderStatus.completed ? DateTime.now() : null,
      );
    }
  }

  // Calculate fare (simplified)
  double _calculateFare(double pickupLat, double pickupLng, double dropoffLat, double dropoffLng) {
    final distance = _calculateDistance(pickupLat, pickupLng, dropoffLat, dropoffLng);
    return (distance * 2000) + 5000; // 2000 UZS per km + 5000 UZS base fare
  }

  // Calculate distance (simplified)
  double _calculateDistance(double pickupLat, double pickupLng, double dropoffLat, double dropoffLng) {
    // Simple distance calculation (not accurate for real-world use)
    final latDiff = (dropoffLat - pickupLat).abs();
    final lngDiff = (dropoffLng - pickupLng).abs();
    return (latDiff + lngDiff) * 111; // Rough conversion to km
  }

  // Calculate duration (simplified)
  int _calculateDuration(double pickupLat, double pickupLng, double dropoffLat, double dropoffLng) {
    final distance = _calculateDistance(pickupLat, pickupLng, dropoffLat, dropoffLng);
    return (distance * 2).round(); // Assume 30 km/h average speed
  }

  // Update user profile
  void updateUserProfile({
    String? name,
    String? phone,
    String? lastPickup,
  }) {
    // In a real app, this would update the user data
    print('User profile updated: name=$name, phone=$phone, lastPickup=$lastPickup');
  }
}
