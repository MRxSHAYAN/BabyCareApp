// Firestore cart persistence — users/{uid}/cart/{productId}
// Uncomment Firebase lines after `flutterfire configure`.

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:babycare/core/data/products.dart';
import 'package:babycare/core/data/app_state.dart';

class CartService {
  // final _db = FirebaseFirestore.instance;
  // CollectionReference _ref(String uid) =>
  //     _db.collection('users').doc(uid).collection('cart');

  Future<List<CartItem>> loadCart(String uid) async {
    // try {
    //   final snap = await _ref(uid).get();
    //   final items = <CartItem>[];
    //   for (final doc in snap.docs) {
    //     final d = doc.data() as Map<String, dynamic>;
    //     final product = allProducts.firstWhere(
    //       (p) => p.id == d['productId'],
    //       orElse: () => allProducts.first,
    //     );
    //     items.add(CartItem(product: product, qty: d['qty']));
    //   }
    //   return items;
    // } catch (_) { return []; }
    return [];
  }

  Future<void> saveCart(String uid, List<CartItem> items) async {
    // try {
    //   final ref = _ref(uid);
    //   final batch = _db.batch();
    //   final existing = await ref.get();
    //   for (final d in existing.docs) batch.delete(d.reference);
    //   for (final item in items) {
    //     batch.set(ref.doc(item.product.id), {
    //       'productId': item.product.id, 'qty': item.qty,
    //     });
    //   }
    //   await batch.commit();
    // } catch (_) {}
  }

  Future<void> clearCart(String uid) async {
    await saveCart(uid, []);
  }
}
