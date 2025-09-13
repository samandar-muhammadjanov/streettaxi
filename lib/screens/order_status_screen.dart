import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_theme.dart';
import 'package:provider/provider.dart';
import '../services/static_data_service.dart';
import '../models/order_model.dart';
import '../utils/app_strings.dart';

class OrderStatusScreen extends StatefulWidget {
  final String orderId;
  
  const OrderStatusScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  late StaticDataService _staticDataService;
  OrderModel? _order;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _staticDataService = Provider.of<StaticDataService>(context, listen: false);
    _loadOrder();
  }

  void _loadOrder() {
    setState(() {
      _order = _staticDataService.getOrderById(widget.orderId);
      _isLoading = false;
    });
  }

  Future<void> _cancelOrder() async {
    if (_order == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.cancelOrder),
        content: const Text(AppStrings.confirmCancelOrder),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.no),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppStrings.yesCancel),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        _staticDataService.updateOrderStatus(widget.orderId, OrderStatus.cancelled);
        if (mounted) {
          context.go('/home');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${AppStrings.errorCancelingOrder}: ${e.toString()}'),
              backgroundColor: AppTheme.errorRed,
            ),
          );
        }
      }
    }
  }

  Future<void> _callDriver() async {
        // Driver info is static for demo

    // In a real app, you would get the driver's phone number from the database
    // For now, we'll use a placeholder
    final phoneNumber = '+998901234567';
    final uri = Uri.parse('tel:$phoneNumber');
    
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not make phone call'),
            backgroundColor: AppTheme.errorRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppTheme.lightGray,
        appBar: AppBar(
          title: const Text('Order Status'),
          backgroundColor: AppTheme.primaryYellow,
          foregroundColor: AppTheme.primaryBlack,
        ),
        body: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryYellow),
          ),
        ),
      );
    }

    if (_order == null) {
      return Scaffold(
        backgroundColor: AppTheme.lightGray,
        appBar: AppBar(
          title: const Text('Order Status'),
          backgroundColor: AppTheme.primaryYellow,
          foregroundColor: AppTheme.primaryBlack,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: AppTheme.errorRed,
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.orderNotFound,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text(AppStrings.goHome),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.lightGray,
      appBar: AppBar(
        title: const Text(AppStrings.orderStatus),
        backgroundColor: AppTheme.primaryYellow,
        foregroundColor: AppTheme.primaryBlack,
        actions: [
          if (_order!.status == OrderStatus.searching ||
              _order!.status == OrderStatus.accepted)
            TextButton(
              onPressed: _cancelOrder,
              child: const Text(
                AppStrings.cancelOrder,
                style: TextStyle(color: AppTheme.primaryBlack),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Status card
              _buildStatusCard(),
              const SizedBox(height: 24),

              // Order details
              _buildOrderDetailsCard(),
              const SizedBox(height: 24),

              // Driver info (if available)
              // Driver contact is always available for demo
            ...[
                _buildDriverCard(),
                const SizedBox(height: 24),
              ],

              // Action buttons
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    Color statusColor;
    IconData statusIcon;
    
    switch (_order!.status) {
      case OrderStatus.pending:
        statusColor = AppTheme.primaryYellow;
        statusIcon = Icons.schedule;
        break;
      case OrderStatus.searching:
        statusColor = AppTheme.warningOrange;
        statusIcon = Icons.search;
        break;
      case OrderStatus.accepted:
        statusColor = AppTheme.successGreen;
        statusIcon = Icons.check_circle;
        break;
      case OrderStatus.inProgress:
        statusColor = AppTheme.primaryYellow;
        statusIcon = Icons.local_taxi;
        break;
      case OrderStatus.completed:
        statusColor = AppTheme.successGreen;
        statusIcon = Icons.done_all;
        break;
      case OrderStatus.cancelled:
        statusColor = AppTheme.errorRed;
        statusIcon = Icons.cancel;
        break;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(
              statusIcon,
              size: 48,
              color: statusColor,
            ),
            const SizedBox(height: 16),
            Text(
                  _order!.statusText,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            if (_order!.status == OrderStatus.searching)
              Text(
                'Please wait while we find a driver for you',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderDetailsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.orderDetails,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              icon: Icons.location_on,
              label: 'Pickup',
                  value: _order!.pickupLocation,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              icon: Icons.flag,
              label: 'Destination',
              value: _order!.dropoffLocation,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              icon: Icons.attach_money,
              label: 'Price',
              value: _order!.formattedFare,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDriverCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.driverInfo,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              icon: Icons.person,
              label: 'Driver',
                  value: 'John Driver',
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              icon: Icons.directions_car,
              label: 'Car',
              value: 'ABC-123 - Toyota Camry',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppTheme.primaryYellow,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
            // Driver contact is always available for demo
            ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _callDriver,
              icon: const Icon(Icons.phone),
              label: const Text('Call Driver'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.successGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => context.go('/home'),
            child: const Text('Back to Home'),
          ),
        ),
      ],
    );
  }
}
