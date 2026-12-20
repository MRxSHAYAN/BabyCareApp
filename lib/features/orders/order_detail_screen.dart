import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/orders.dart';

class OrderDetailScreen extends StatelessWidget {
  final Order order;
  const OrderDetailScreen({super.key, required this.order});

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
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                children: [
                  _OrderMetaCard(order: order),
                  const SizedBox(height: 14),
                  _ItemsCard(order: order),
                  const SizedBox(height: 14),
                  _PriceSummaryCard(order: order),
                  const SizedBox(height: 14),
                  _ShippingPaymentCard(order: order),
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
                    'Order Details',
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
            // Status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: order.status.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(order.status.icon,
                      size: 12, color: order.status.color),
                  const SizedBox(width: 5),
                  Text(
                    order.status.displayLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: order.status.color,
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

// ── Order meta ────────────────────────────────────────────────────────────────

class _OrderMetaCard extends StatelessWidget {
  final Order order;
  const _OrderMetaCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        children: [
          _MetaRow(label: 'Order ID',    value: order.id),
          const _Divider(),
          _MetaRow(label: 'Order Date',  value: order.date),
          const _Divider(),
          _MetaRow(
            label: 'Est. Delivery',
            value: order.status == OrderStatus.cancelled
                ? 'Cancelled'
                : order.parcel.estimatedDelivery,
            valueColor: order.status == OrderStatus.cancelled
                ? AppColors.error
                : null,
          ),
          const _Divider(),
          _MetaRow(label: 'Items',       value: '${order.itemCount} ${order.itemCount == 1 ? "item" : "items"}'),
        ],
      ),
    );
  }
}

// ── Ordered items ─────────────────────────────────────────────────────────────

class _ItemsCard extends StatelessWidget {
  final Order order;
  const _ItemsCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ordered Items',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(order.items.length, (i) {
            final item = order.items[i];
            final isLast = i == order.items.length - 1;
            return Column(
              children: [
                _OrderItemRow(item: item),
                if (!isLast) ...[
                  const SizedBox(height: 10),
                  const Divider(height: 1, color: AppColors.divider),
                  const SizedBox(height: 10),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _OrderItemRow extends StatelessWidget {
  final OrderItem item;
  const _OrderItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product image
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 60,
            height: 60,
            color: item.cardBg,
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Center(
                child: Icon(Icons.inventory_2_outlined,
                    color: AppColors.border, size: 22),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Name + size + qty
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.brand,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.size}  ·  Qty: ${item.qty}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),

        // Line total
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              item.formattedLineTotal,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            if (item.qty > 1) ...[
              const SizedBox(height: 2),
              Text(
                '${item.formattedUnitPrice} each',
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.hintText,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// ── Price summary ─────────────────────────────────────────────────────────────

class _PriceSummaryCard extends StatelessWidget {
  final Order order;
  const _PriceSummaryCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Price Summary',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),
          _PriceRow(label: 'Subtotal',  value: order.formattedSubtotal),
          const SizedBox(height: 8),
          _PriceRow(
            label: 'Delivery',
            value: order.formattedDelivery,
            valueColor: order.deliveryCharge == 0 ? AppColors.success : null,
          ),
          if (order.discount > 0) ...[
            const SizedBox(height: 8),
            _PriceRow(
              label: 'Discount',
              value: order.formattedDiscount,
              valueColor: AppColors.success,
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: AppColors.border),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              Text(
                order.formattedTotal,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _PriceRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: AppColors.secondaryText)),
        Text(value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.text,
            )),
      ],
    );
  }
}

// ── Shipping + payment ────────────────────────────────────────────────────────

class _ShippingPaymentCard extends StatelessWidget {
  final Order order;
  const _ShippingPaymentCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Shipping & Payment',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 14),

          // Shipping address
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 15, color: AppColors.hintText),
              const SizedBox(width: 8),
              const SizedBox(
                width: 100,
                child: Text('Ship to',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.secondaryText)),
              ),
              Expanded(
                child: Text(
                  '${order.address},\n${order.city}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Payment method
          Row(
            children: [
              const Icon(Icons.payment_outlined,
                  size: 15, color: AppColors.hintText),
              const SizedBox(width: 8),
              const SizedBox(
                width: 100,
                child: Text('Payment',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.secondaryText)),
              ),
              Expanded(
                child: Text(
                  order.paymentMethod,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Payment status
          Row(
            children: [
              const Icon(Icons.verified_outlined,
                  size: 15, color: AppColors.hintText),
              const SizedBox(width: 8),
              const SizedBox(
                width: 100,
                child: Text('Status',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.secondaryText)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: order.isPaid
                      ? AppColors.successLight
                      : AppColors.warningLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.isPaid ? 'Paid' : 'Cash on Delivery',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: order.isPaid
                        ? AppColors.success
                        : AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Shared widgets ────────────────────────────────────────────────────────────

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _MetaRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.secondaryText)),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) =>
      const Divider(height: 1, color: AppColors.divider);
}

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
