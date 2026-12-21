// lib/backend/firebase/firestore/order_service.dart
//
// Firestore orders service — stub only.
// No Firebase packages are installed yet.
//
// Firestore collection : orders
// Document ID          : auto-generated Firestore ID
//
// Schema
// ──────
// Field            Type        Required   Notes
// id               String      yes        same as document ID
// userId           String      yes        Firebase Auth UID of the buyer
// date             Timestamp   yes
// status           String      yes        "placed" | "confirmed" | "preparing" |
//                                         "packed" | "shipped" | "outForDelivery" |
//                                         "delivered" | "cancelled"
// address          String      yes
// city             String      yes
// paymentMethod    String      yes        "JazzCash" | "Easypaisa" | "Card" | "Cash on Delivery"
// isPaid           Boolean     yes
// deliveryCharge   Number      yes        PKR integer, 0 = free
// discount         Number      yes        PKR integer, 0 = no discount
//
// Sub-collection: orders/{orderId}/items
// ──────────────────────────────────────
// Field       Type     Required
// productId   String   yes
// name        String   yes
// brand       String   yes
// size        String   yes
// unitPrice   Number   yes   PKR integer
// qty         Number   yes
// imageUrl    String   yes
//
// Sub-document: orders/{orderId}/parcel
// ──────────────────────────────────────
// Field              Type     Required
// trackingNumber     String   yes
// courier            String   yes
// deliveryPartner    String   yes
// estimatedDelivery  String   yes   human-readable, e.g. "Jul 15, 2025"
// currentLocation    String   no    updated by courier integration

import 'package:babycare/core/data/orders.dart';

class OrderService {
  // Fetch all orders for the given user, newest first.
  // Firebase:
  //   final snap = await FirebaseFirestore.instance
  //       .collection('orders')
  //       .where('userId', isEqualTo: uid)
  //       .orderBy('date', descending: true)
  //       .get();
  Future<List<Order>> getOrdersForUser(String uid) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Fetch a single order by its Firestore document ID.
  Future<Order?> getOrder(String orderId) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Write a new order document to Firestore.
  // Returns the generated document ID.
  // Firebase:
  //   final ref = await FirebaseFirestore.instance.collection('orders').add({...});
  //   return ref.id;
  Future<String> placeOrder(Order order, String userId) async {
    throw UnimplementedError('Connect Firestore first.');
  }

  // Update the status field of an existing order.
  // Firebase:
  //   await FirebaseFirestore.instance
  //       .collection('orders').doc(orderId)
  //       .update({'status': status.name});
  Future<void> updateStatus(String orderId, OrderStatus status) async {
    throw UnimplementedError('Connect Firestore first.');
  }
}
