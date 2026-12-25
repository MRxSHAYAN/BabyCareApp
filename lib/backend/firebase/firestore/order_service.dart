// Firestore orders collection.
// Uncomment Firebase lines after `flutterfire configure`.
//
// Collection: orders/{orderId}
//   userId, date, status, address, city, paymentMethod,
//   isPaid, deliveryCharge, discount
//
// Sub-collection: orders/{orderId}/items
//   productId, name, brand, size, unitPrice, qty, imageUrl
//
// Sub-collection: orders/{orderId}/parcel
//   trackingNumber, courier, deliveryPartner, estimatedDelivery, currentLocation

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/orders.dart';

class OrderService {
  // final _db = FirebaseFirestore.instance;
  // CollectionReference get _col => _db.collection('orders');

  Future<List<Order>> getOrdersForUser(String uid) async {
    // try {
    //   final snap = await _col
    //       .where('userId', isEqualTo: uid)
    //       .orderBy('date', descending: true)
    //       .get();
    //   return Future.wait(snap.docs.map(_fromDoc));
    // } catch (_) {
    //   return sampleOrders;
    // }
    return sampleOrders;
  }

  Future<Order?> getOrder(String orderId) async {
    // try {
    //   final doc = await _col.doc(orderId).get();
    //   if (!doc.exists) return null;
    //   return _fromDoc(doc);
    // } catch (_) { return null; }
    return null;
  }

  Future<String> placeOrder(Order order, String userId) async {
    // final ref = _col.doc();
    // final batch = _db.batch();
    // batch.set(ref, {
    //   'id': ref.id, 'userId': userId,
    //   'date': FieldValue.serverTimestamp(),
    //   'status': order.status.name,
    //   'address': order.address, 'city': order.city,
    //   'paymentMethod': order.paymentMethod, 'isPaid': order.isPaid,
    //   'deliveryCharge': order.deliveryCharge, 'discount': order.discount,
    // });
    // for (final item in order.items) {
    //   batch.set(ref.collection('items').doc(), {
    //     'productId': item.productId, 'name': item.name,
    //     'brand': item.brand,         'size': item.size,
    //     'unitPrice': item.unitPrice, 'qty': item.qty,
    //     'imageUrl': item.imageUrl,
    //   });
    // }
    // batch.set(ref.collection('parcel').doc('info'), {
    //   'trackingNumber': order.parcel.trackingNumber,
    //   'courier': order.parcel.courier,
    //   'deliveryPartner': order.parcel.deliveryPartner,
    //   'estimatedDelivery': order.parcel.estimatedDelivery,
    //   'currentLocation': order.parcel.currentLocation,
    // });
    // await batch.commit();
    // return ref.id;
    return '#TBH-STUB';
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    // await _col.doc(orderId).update({'status': status.name});
  }

  Future<void> cancelOrder(String orderId) async {
    await updateStatus(orderId, OrderStatus.cancelled);
  }

  // Stream<List<Order>> watchOrders(String uid) => _col
  //     .where('userId', isEqualTo: uid)
  //     .orderBy('date', descending: true)
  //     .snapshots()
  //     .asyncMap((s) => Future.wait(s.docs.map(_fromDoc)));

  // Future<Order> _fromDoc(DocumentSnapshot doc) async {
  //   final d = doc.data() as Map<String, dynamic>;
  //   final itemsSnap = await doc.reference.collection('items').get();
  //   final items = itemsSnap.docs.map((s) {
  //     final i = s.data();
  //     return OrderItem(
  //       productId: i['productId'], name: i['name'], brand: i['brand'],
  //       size: i['size'],           unitPrice: i['unitPrice'], qty: i['qty'],
  //       imageUrl: i['imageUrl'],   cardBg: AppColors.catCare,
  //     );
  //   }).toList();
  //   final pd = (await doc.reference.collection('parcel').doc('info').get()).data() ?? {};
  //   return Order(
  //     id: d['id'],
  //     date: (d['date'] as Timestamp).toDate().toString(),
  //     status: OrderStatus.values.byName(d['status']),
  //     address: d['address'],         city: d['city'],
  //     paymentMethod: d['paymentMethod'], isPaid: d['isPaid'],
  //     deliveryCharge: d['deliveryCharge'], discount: d['discount'],
  //     items: items,
  //     parcel: ParcelInfo(
  //       trackingNumber: pd['trackingNumber'] ?? '',
  //       courier: pd['courier'] ?? '',
  //       deliveryPartner: pd['deliveryPartner'] ?? '',
  //       estimatedDelivery: pd['estimatedDelivery'] ?? '',
  //       currentLocation: pd['currentLocation'],
  //     ),
  //   );
  // }
}
