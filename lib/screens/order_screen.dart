import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../services/static_data_service.dart';
import '../models/user_model.dart';
import '../utils/app_strings.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _pickupController = TextEditingController();
  final _destinationController = TextEditingController();
  final _notesController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  UserModel? _user;
  bool _isLoading = false;
  bool _isGettingLocation = false;
  double? _priceEstimate;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserData();
    });
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _loadUserData() {
    final staticDataService = Provider.of<StaticDataService>(context, listen: false);
    setState(() {
      _user = staticDataService.currentUser;
      if (_user?.lastPickup != null) {
        _pickupController.text = _user!.lastPickup!;
      }
    });
  }

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    try {
      // Simulate getting current location
      await Future.delayed(const Duration(seconds: 1));
      
      // Use a default location for demo purposes
      const defaultLocation = 'Current Location, Tashkent';
      
      setState(() {
        _pickupController.text = defaultLocation;
        _calculatePrice();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.usingDefaultLocation),
            backgroundColor: AppTheme.primaryYellow,
          ),
        );
      }
    } finally {
      setState(() {
        _isGettingLocation = false;
      });
    }
  }

  void _calculatePrice() {
    if (_pickupController.text.isNotEmpty) {
      // Simple price calculation based on text length for demo
      final basePrice = 5000.0;
      final price = basePrice + (_pickupController.text.length * 100);
      setState(() {
        _priceEstimate = price;
      });
    }
  }

  void _createOrder() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final staticDataService = Provider.of<StaticDataService>(context, listen: false);
      
      final order = staticDataService.createOrder(
        pickupLocation: _pickupController.text.trim(),
        dropoffLocation: _destinationController.text.trim().isNotEmpty 
            ? _destinationController.text.trim() 
            : 'Tashkent City',
        pickupLat: 41.2995, // Mock coordinates
        pickupLng: 69.2401,
        dropoffLat: 41.3111,
        dropoffLng: 69.2797,
      );

      if (mounted) {
        context.go('/order-status', extra: order.id);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Order created successfully!'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightGray,
      appBar: AppBar(
        title: const Text(AppStrings.newOrder),
        backgroundColor: AppTheme.primaryYellow,
        foregroundColor: AppTheme.primaryBlack,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Pickup location
                TextFormField(
                  controller: _pickupController,
                  decoration: InputDecoration(
                    labelText: AppStrings.pickupLocation,
                    hintText: AppStrings.enterPickupLocation,
                    prefixIcon: const Icon(Icons.location_on),
                    suffixIcon: IconButton(
                      icon: _isGettingLocation
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.my_location),
                      onPressed: _isGettingLocation ? null : _getCurrentLocation,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppStrings.enterPickupAndDestination;
                    }
                    return null;
                  },
                  onChanged: (_) => _calculatePrice(),
                ),
                const SizedBox(height: 16),

                // Destination location
                TextFormField(
                  controller: _destinationController,
                  decoration: InputDecoration(
                    labelText: AppStrings.destination,
                    hintText: AppStrings.enterDestination,
                    prefixIcon: const Icon(Icons.flag),
                  ),
                  onChanged: (_) => _calculatePrice(),
                ),
                const SizedBox(height: 16),

                // Ride notes
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.specialInstructions,
                    hintText: AppStrings.specialInstructionsHint,
                    prefixIcon: Icon(Icons.note),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 24),

                // Price estimate
                if (_priceEstimate != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryYellow.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.primaryYellow),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.priceEstimate,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${_priceEstimate?.toStringAsFixed(0) ?? '--'} ${AppStrings.currency}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryYellow,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Confirm order button
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _createOrder,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryYellow,
                      foregroundColor: AppTheme.primaryBlack,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 8,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlack),
                            ),
                          )
                        : Text(
                            AppStrings.orderTaxi,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),

                // Info text
                Text(
                  AppStrings.specialInstructionsInfo,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
