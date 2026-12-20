import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/orders.dart';
import 'package:babycare/features/orders/order_detail_screen.dart';

class TrackOrderScreen extends StatelessWidget {
  final Order order;
  const TrackOrderScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            _Header(order: order),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                children: [
                  _StatusCard(order: order),
                  const SizedBox(height: 16),
                  _TrackingTimeline(order: order),
                  const SizedBox(height: 16),
                  _ParcelInfoCard(order: order),
                  const SizedBox(height: 16),
                  _DeliveryAddressCard(order: order),
                  const SizedBox(height: 16),
                  _ActionsCard(order: order),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Page header ───────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final Order order;
  const _Header({required this.order});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_rounded,
                  size: 22, color: AppColors.text),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Track Order',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                      letterSpacing: -0.3,
                    ),
                  ),
                  Text(
                    order.id,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Status summary card ───────────────────────────────────────────────────────

class _StatusCard extends StatelessWidget {
  final Order order;
  const _StatusCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final status = order.status;
    return _Card(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: status.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(status.icon, size: 22, color: status.color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.displayLabel,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: status.color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _statusSubtitle(order),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Est. Delivery',
                style: TextStyle(fontSize: 10, color: AppColors.hintText),
              ),
              const SizedBox(height: 2),
              Text(
                order.status == OrderStatus.cancelled
                    ? 'Cancelled'
                    : order.parcel.estimatedDelivery,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: order.status == OrderStatus.cancelled
                      ? AppColors.error
                      : AppColors.text,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _statusSubtitle(Order o) {
    switch (o.status) {
      case OrderStatus.placed:          return 'Waiting for seller confirmation';
      case OrderStatus.confirmed:       return 'Seller has confirmed your order';
      case OrderStatus.preparing:       return 'Your items are being prepared';
      case OrderStatus.packed:          return 'Packed and ready to dispatch';
      case OrderStatus.shipped:         return 'In transit · ${o.parcel.currentLocation ?? ''}';
      case OrderStatus.outForDelivery:  return 'Arriving today';
      case OrderStatus.delivered:       return 'Delivered on ${o.parcel.estimatedDelivery}';
      case OrderStatus.cancelled:       return 'This order was cancelled';
    }
  }
}

// ── Tracking timeline ─────────────────────────────────────────────────────────

class _TrackingTimeline extends StatelessWidget {
  final Order order;
  const _TrackingTimeline({required this.order});

  @override
  Widget build(BuildContext context) {
    final stages = order.timeline;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Delivery Progress',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(stages.length, (i) {
            final isLast = i == stages.length - 1;
            return _TimelineRow(
              stage: stages[i],
              isLast: isLast,
            );
          }),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final TrackingStage stage;
  final bool isLast;
  const _TimelineRow({required this.stage, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final completed = stage.state == StageState.completed;
    final current   = stage.state == StageState.current;
    final upcoming  = stage.state == StageState.upcoming;

    final Color dotColor;
    final Color lineColor;
    final Color iconColor;
    final Color dotBg;

    if (completed) {
      dotColor  = AppColors.success;
      dotBg     = AppColors.successLight;
      lineColor = AppColors.success;
      iconColor = AppColors.success;
    } else if (current) {
      dotColor  = AppColors.primary;
      dotBg     = AppColors.primaryLight;
      lineColor = AppColors.border;
      iconColor = AppColors.primary;
    } else {
      dotColor  = AppColors.border;
      dotBg     = AppColors.background;
      lineColor = AppColors.border;
      iconColor = AppColors.hintText;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Left column: dot + line ─────────────
          SizedBox(
            width: 36,
            child: Column(
              children: [
                // Dot / icon circle
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: dotBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: dotColor, width: 1.5),
                  ),
                  child: Icon(stage.icon, size: 15, color: iconColor),
                ),
                // Connector line
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      color: lineColor,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // ── Right column: text ──────────────────
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          stage.title,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: current || completed
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: upcoming
                                ? AppColors.hintText
                                : AppColors.text,
                          ),
                        ),
                      ),
                      if (stage.dateTime != null)
                        Text(
                          stage.dateTime!,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.hintText,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stage.description,
                    style: TextStyle(
                      fontSize: 11,
                      color: upcoming
                          ? AppColors.hintText
                          : AppColors.secondaryText,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Parcel information card ───────────────────────────────────────────────────

class _ParcelInfoCard extends StatelessWidget {
  final Order order;
  const _ParcelInfoCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final p = order.parcel;
    final isCancelled = order.status == OrderStatus.cancelled;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Parcel Information',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),
          _InfoRow(icon: Icons.qr_code_rounded,         label: 'Tracking No.',  value: p.trackingNumber),
          const SizedBox(height: 10),
          _InfoRow(icon: Icons.local_shipping_outlined,  label: 'Courier',       value: p.courier),
          const SizedBox(height: 10),
          _InfoRow(icon: Icons.person_pin_circle_outlined, label: 'Partner',     value: p.deliveryPartner),
          if (!isCancelled && p.currentLocation != null) ...[
            const SizedBox(height: 10),
            _InfoRow(
              icon: Icons.location_on_outlined,
              label: 'Current Location',
              value: p.currentLocation!,
              valueColor: AppColors.primary,
            ),
          ],
          if (!isCancelled) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.warningLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
              ),
              child: const Text(
                'Tracking information is sample data. Live courier tracking will be available after Firebase integration.',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.warning,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: AppColors.hintText),
        const SizedBox(width: 8),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.secondaryText),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.text,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Delivery address card ─────────────────────────────────────────────────────

class _DeliveryAddressCard extends StatelessWidget {
  final Order order;
  const _DeliveryAddressCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.home_outlined,
                size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delivery Address',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${order.address},',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                    height: 1.5,
                  ),
                ),
                Text(
                  order.city,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Action buttons card ───────────────────────────────────────────────────────

class _ActionsCard extends StatelessWidget {
  final Order order;
  const _ActionsCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final canCancel = order.status == OrderStatus.placed ||
        order.status == OrderStatus.confirmed;

    final isDelivered  = order.status == OrderStatus.delivered;
    final isCancelled  = order.status == OrderStatus.cancelled;

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Actions',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),

          // View Order Details — always available
          _ActionBtn(
            icon: Icons.receipt_long_outlined,
            label: 'View Order Details',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OrderDetailScreen(order: order),
              ),
            ),
          ),

          // Invoice — only when delivered
          if (isDelivered) ...[
            const SizedBox(height: 10),
            _ActionBtn(
              icon: Icons.download_outlined,
              label: 'Download Invoice',
              onTap: () => _showSnack(context, 'Invoice download will be available after Firebase integration.'),
            ),
          ],

          const SizedBox(height: 10),
          _ActionBtn(
            icon: Icons.headset_mic_outlined,
            label: 'Contact Support',
            onTap: () => _showSnack(context, 'Support chat will be available after Firebase integration.'),
          ),

          // Buy Again — only when delivered
          if (isDelivered) ...[
            const SizedBox(height: 10),
            _ActionBtn(
              icon: Icons.refresh_rounded,
              label: 'Buy Again',
              onTap: () => _showSnack(context, 'Reorder feature coming soon.'),
            ),
          ],

          // Continue Shopping — always
          const SizedBox(height: 10),
          _ActionBtn(
            icon: Icons.shopping_bag_outlined,
            label: 'Continue Shopping',
            onTap: () => Navigator.popUntil(context, (r) => r.isFirst),
          ),

          // Cancel — only when order can still be cancelled
          if (canCancel) ...[
            const SizedBox(height: 10),
            _ActionBtn(
              icon: Icons.cancel_outlined,
              label: 'Cancel Order',
              isDestructive: true,
              onTap: () => _confirmCancel(context),
            ),
          ],

          if (isCancelled) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.errorLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
              ),
              child: const Text(
                'This order was cancelled. Any payment will be refunded within 3–5 business days.',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.error,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,
            style: const TextStyle(fontSize: 13)),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: AppColors.text,
      ),
    );
  }

  void _confirmCancel(BuildContext context) {
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Cancel Order',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.text)),
        content: const Text(
          'Are you sure you want to cancel this order? This action cannot be undone.',
          style: TextStyle(fontSize: 13, color: AppColors.secondaryText, height: 1.5),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Keep Order',
                style: TextStyle(color: AppColors.secondaryText, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Order cancellation requires Firebase integration.',
                      style: TextStyle(fontSize: 13)),
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: AppColors.text,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Cancel Order',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  const _ActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : AppColors.text;
    final bg    = isDestructive ? AppColors.errorLight : AppColors.background;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  size: 18, color: color.withValues(alpha: 0.5)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Shared card container ─────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}
