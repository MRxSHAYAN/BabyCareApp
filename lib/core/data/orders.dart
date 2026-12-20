import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

// ── Order item ────────────────────────────────────────────────────────────────
// Represents one line item inside an order.
// Field names map directly to a Firestore sub-collection schema.

class OrderItem {
  final String productId;
  final String name;
  final String brand;
  final String size;
  final int unitPrice;   // PKR, integer
  final int qty;
  final String imageUrl;
  final Color cardBg;    // UI only — not stored in Firestore

  const OrderItem({
    required this.productId,
    required this.name,
    required this.brand,
    required this.size,
    required this.unitPrice,
    required this.qty,
    required this.imageUrl,
    required this.cardBg,
  });

  int get lineTotal => unitPrice * qty;

  String get formattedUnitPrice => 'PKR ${_fmt(unitPrice)}';
  String get formattedLineTotal => 'PKR ${_fmt(lineTotal)}';

  static String _fmt(int n) {
    final s = n.toString();
    if (s.length <= 3) return s;
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

// ── Tracking stage ────────────────────────────────────────────────────────────
// One step in the parcel timeline.

enum StageState { completed, current, upcoming }

class TrackingStage {
  final String title;
  final String description;
  final IconData icon;
  final String? dateTime; // null means not yet reached
  final StageState state;

  const TrackingStage({
    required this.title,
    required this.description,
    required this.icon,
    this.dateTime,
    required this.state,
  });
}

// ── Order status ──────────────────────────────────────────────────────────────

enum OrderStatus { placed, confirmed, preparing, packed, shipped, outForDelivery, delivered, cancelled }

extension OrderStatusEx on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.placed:          return 'Order Placed';
      case OrderStatus.confirmed:       return 'Confirmed';
      case OrderStatus.preparing:       return 'Preparing';
      case OrderStatus.packed:          return 'Packed';
      case OrderStatus.shipped:         return 'Shipped';
      case OrderStatus.outForDelivery:  return 'Out for Delivery';
      case OrderStatus.delivered:       return 'Delivered';
      case OrderStatus.cancelled:       return 'Cancelled';
    }
  }

  String get displayLabel {
    switch (this) {
      case OrderStatus.outForDelivery: return 'Out for Delivery';
      default:                         return label;
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.delivered:       return AppColors.success;
      case OrderStatus.cancelled:       return AppColors.error;
      case OrderStatus.outForDelivery:  return AppColors.warning;
      default:                          return AppColors.primary;
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.placed:          return Icons.receipt_long_rounded;
      case OrderStatus.confirmed:       return Icons.check_circle_outline_rounded;
      case OrderStatus.preparing:       return Icons.inventory_2_outlined;
      case OrderStatus.packed:          return Icons.archive_outlined;
      case OrderStatus.shipped:         return Icons.local_shipping_outlined;
      case OrderStatus.outForDelivery:  return Icons.delivery_dining_rounded;
      case OrderStatus.delivered:       return Icons.check_circle_rounded;
      case OrderStatus.cancelled:       return Icons.cancel_rounded;
    }
  }
}

// ── Parcel info ───────────────────────────────────────────────────────────────

class ParcelInfo {
  final String trackingNumber;
  final String courier;
  final String deliveryPartner;
  final String estimatedDelivery;
  final String? currentLocation; // null until shipped

  const ParcelInfo({
    required this.trackingNumber,
    required this.courier,
    required this.deliveryPartner,
    required this.estimatedDelivery,
    this.currentLocation,
  });
}

// ── Order model ───────────────────────────────────────────────────────────────

class Order {
  final String id;
  final String date;
  final OrderStatus status;
  final String address;
  final String city;
  final String paymentMethod;
  final bool isPaid;
  final int deliveryCharge;   // PKR, 0 = free
  final int discount;         // PKR, 0 = none
  final List<OrderItem> items;
  final ParcelInfo parcel;

  const Order({
    required this.id,
    required this.date,
    required this.status,
    required this.address,
    required this.city,
    required this.paymentMethod,
    required this.isPaid,
    required this.deliveryCharge,
    required this.discount,
    required this.items,
    required this.parcel,
  });

  int get subtotal => items.fold(0, (s, i) => s + i.lineTotal);
  int get total    => subtotal + deliveryCharge - discount;

  String get formattedSubtotal      => 'PKR ${OrderItem._fmt(subtotal)}';
  String get formattedDelivery      => deliveryCharge == 0 ? 'Free' : 'PKR ${OrderItem._fmt(deliveryCharge)}';
  String get formattedDiscount      => discount == 0 ? '—' : '- PKR ${OrderItem._fmt(discount)}';
  String get formattedTotal         => 'PKR ${OrderItem._fmt(total)}';

  int get itemCount => items.fold(0, (s, i) => s + i.qty);

  /// Builds the timeline stages based on the current status.
  List<TrackingStage> get timeline {
    final stages = [
      OrderStatus.placed,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.packed,
      OrderStatus.shipped,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];

    // Cancelled orders get a single-stage timeline.
    if (status == OrderStatus.cancelled) {
      return [
        TrackingStage(
          title: 'Order Placed',
          description: 'Your order was received.',
          icon: Icons.receipt_long_rounded,
          dateTime: date,
          state: StageState.completed,
        ),
        const TrackingStage(
          title: 'Order Cancelled',
          description: 'This order was cancelled.',
          icon: Icons.cancel_outlined,
          state: StageState.current,
        ),
      ];
    }

    // Descriptions for each stage.
    const descriptions = {
      OrderStatus.placed:         'We have received your order.',
      OrderStatus.confirmed:      'Your order has been confirmed.',
      OrderStatus.preparing:      'The seller is preparing your items.',
      OrderStatus.packed:         'Your order has been packed and is ready to ship.',
      OrderStatus.shipped:        'Your parcel is on its way.',
      OrderStatus.outForDelivery: 'Your parcel is out for delivery today.',
      OrderStatus.delivered:      'Your order was delivered successfully.',
    };

    // Sample timestamps — in a real app these come from Firestore.
    final timestamps = _sampleTimestamps[id] ?? {};

    final currentIndex = stages.indexOf(status);

    return List.generate(stages.length, (i) {
      final s = stages[i];
      StageState state;
      if (i < currentIndex) {
        state = StageState.completed;
      } else if (i == currentIndex) {
        state = StageState.current;
      } else {
        state = StageState.upcoming;
      }

      return TrackingStage(
        title: s.displayLabel,
        description: descriptions[s]!,
        icon: s.icon,
        dateTime: timestamps[s],
        state: state,
      );
    });
  }
}

// ── Sample timestamps keyed by order id ──────────────────────────────────────
// These exist only while Firestore is not connected.
// Each entry maps OrderStatus → human-readable date+time string.

const _sampleTimestamps = <String, Map<OrderStatus, String>>{
  '#TBH-10234': {
    OrderStatus.placed:         'Jul 12, 2025 · 09:14 AM',
    OrderStatus.confirmed:      'Jul 12, 2025 · 09:47 AM',
    OrderStatus.preparing:      'Jul 12, 2025 · 11:30 AM',
    OrderStatus.packed:         'Jul 13, 2025 · 08:05 AM',
    OrderStatus.shipped:        'Jul 13, 2025 · 02:20 PM',
    OrderStatus.outForDelivery: 'Jul 15, 2025 · 09:00 AM',
    OrderStatus.delivered:      'Jul 15, 2025 · 03:42 PM',
  },
  '#TBH-10198': {
    OrderStatus.placed:    'Jul 5, 2025 · 06:52 PM',
    OrderStatus.confirmed: 'Jul 5, 2025 · 07:10 PM',
    OrderStatus.preparing: 'Jul 6, 2025 · 10:00 AM',
    OrderStatus.packed:    'Jul 7, 2025 · 09:15 AM',
    OrderStatus.shipped:   'Jul 7, 2025 · 03:40 PM',
  },
  '#TBH-10155': {
    OrderStatus.placed:         'Jun 28, 2025 · 11:20 AM',
    OrderStatus.confirmed:      'Jun 28, 2025 · 11:45 AM',
    OrderStatus.preparing:      'Jun 28, 2025 · 02:00 PM',
    OrderStatus.packed:         'Jun 29, 2025 · 08:30 AM',
    OrderStatus.shipped:        'Jun 29, 2025 · 01:00 PM',
    OrderStatus.outForDelivery: 'Jul 1, 2025 · 09:30 AM',
    OrderStatus.delivered:      'Jul 1, 2025 · 02:15 PM',
  },
  '#TBH-10120': {
    OrderStatus.placed: 'Jun 14, 2025 · 03:05 PM',
  },
};

// ── Dummy orders ──────────────────────────────────────────────────────────────

final List<Order> sampleOrders = [
  Order(
    id: '#TBH-10234',
    date: 'Jul 12, 2025',
    status: OrderStatus.delivered,
    address: 'House 14-B, Street 7, F-8/3',
    city: 'Islamabad',
    paymentMethod: 'JazzCash',
    isPaid: true,
    deliveryCharge: 0,
    discount: 100,
    parcel: const ParcelInfo(
      trackingNumber: 'TCS-2025-071234',
      courier: 'TCS Courier',
      deliveryPartner: 'TCS Express',
      estimatedDelivery: 'Jul 15, 2025',
      currentLocation: 'Delivered — Islamabad Hub',
    ),
    items: const [
      OrderItem(
        productId: 'p013',
        name: 'Baby Skincare Gift Set',
        brand: "JOHNSON'S",
        size: '5-piece set',
        unitPrice: 2800,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catCare,
      ),
      OrderItem(
        productId: 'p015',
        name: 'Newborn Diapers',
        brand: 'PAMPERS',
        size: '36 pcs · NB',
        unitPrice: 1850,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catCare,
      ),
    ],
  ),

  Order(
    id: '#TBH-10198',
    date: 'Jul 5, 2025',
    status: OrderStatus.shipped,
    address: 'Flat 3, Block C, Gulshan-e-Iqbal',
    city: 'Karachi',
    paymentMethod: 'Cash on Delivery',
    isPaid: false,
    deliveryCharge: 150,
    discount: 0,
    parcel: const ParcelInfo(
      trackingNumber: 'LCS-2025-070581',
      courier: 'Leopard Courier',
      deliveryPartner: 'Leopard Express',
      estimatedDelivery: 'Jul 10, 2025',
      currentLocation: 'In Transit — Lahore Sorting Hub',
    ),
    items: const [
      OrderItem(
        productId: 'p009',
        name: 'Plush Teddy Bear',
        brand: 'JELLYCAT',
        size: '30 cm',
        unitPrice: 1800,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catToys,
      ),
      OrderItem(
        productId: 'p014',
        name: 'Sensitive Baby Wet Wipes',
        brand: 'HUGGIES',
        size: '80 sheets',
        unitPrice: 750,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/5938567/pexels-photo-5938567.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catCare,
      ),
    ],
  ),

  Order(
    id: '#TBH-10155',
    date: 'Jun 28, 2025',
    status: OrderStatus.delivered,
    address: 'House 22, Cavalry Extension',
    city: 'Lahore',
    paymentMethod: 'Easypaisa',
    isPaid: true,
    deliveryCharge: 0,
    discount: 250,
    parcel: const ParcelInfo(
      trackingNumber: 'OBS-2025-062811',
      courier: 'Overnite Express',
      deliveryPartner: 'Overnite Lahore',
      estimatedDelivery: 'Jul 2, 2025',
      currentLocation: 'Delivered — Lahore Hub',
    ),
    items: const [
      OrderItem(
        productId: 'p005',
        name: 'Anti-Colic Feeding Bottle',
        brand: 'PHILIPS AVENT',
        size: '260 ml',
        unitPrice: 1450,
        qty: 2,
        imageUrl: 'https://images.pexels.com/photos/3662667/pexels-photo-3662667.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catFeeding,
      ),
      OrderItem(
        productId: 'p007',
        name: 'Silicone Feeding Spoon Set',
        brand: 'CHICCO',
        size: '4 pcs',
        unitPrice: 650,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/3737589/pexels-photo-3737589.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catFeeding,
      ),
      OrderItem(
        productId: 'p008',
        name: 'Baby Fruit Puree Pouch',
        brand: 'HEINZ',
        size: '120 g × 4',
        unitPrice: 480,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catFeeding,
      ),
    ],
  ),

  Order(
    id: '#TBH-10120',
    date: 'Jun 14, 2025',
    status: OrderStatus.cancelled,
    address: 'Plot 5, Sector G-11/2',
    city: 'Islamabad',
    paymentMethod: 'JazzCash',
    isPaid: false,
    deliveryCharge: 0,
    discount: 0,
    parcel: const ParcelInfo(
      trackingNumber: 'N/A',
      courier: 'N/A',
      deliveryPartner: 'N/A',
      estimatedDelivery: 'N/A',
    ),
    items: const [
      OrderItem(
        productId: 'p001',
        name: 'Soft Cotton Baby Romper',
        brand: "CARTER'S",
        size: '0–3 months',
        unitPrice: 1200,
        qty: 1,
        imageUrl: 'https://images.pexels.com/photos/35537/child-children-girl-happy.jpg?auto=compress&cs=tinysrgb&w=400',
        cardBg: AppColors.catClothing,
      ),
    ],
  ),
];
