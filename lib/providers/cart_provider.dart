import 'package:flutter/foundation.dart';
import '../models/cart_item.dart' as models;

typedef CartItem = models.CartItem;

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};
  String? _voucherCode;

  static const Map<String, double> _voucherRates = {
    'DISKON10': 0.10,
  };

  Map<String, CartItem> get items {
    return {..._items};
  }

  int get itemCount {
    return _items.length;
  }

  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  String? get voucherCode => _voucherCode;

  double get discountRate =>
      _voucherCode == null ? 0.0 : _voucherRates[_voucherCode]!;

  double get discountAmount => totalAmount * discountRate;

  bool applyVoucher(String code) {
    final normalized = code.trim().toUpperCase();
    if (!_voucherRates.containsKey(normalized)) {
      return false;
    }
    _voucherCode = normalized;
    notifyListeners();
    return true;
  }

  void removeVoucher() {
    _voucherCode = null;
    notifyListeners();
  }

  void addItem(String productId, String title, double price, String imageUrl) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingCartItem) => existingCartItem.copyWith(
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        productId,
        () => CartItem(
          id: DateTime.now().toString(),
          productId: productId,
          title: title,
          price: price,
          quantity: 1,
          imageUrl: imageUrl,
        ),
      );
    }
    notifyListeners();
  }
  
  void increaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingCartItem) => existingCartItem.copyWith(
          quantity: existingCartItem.quantity + 1,
        ),
      );
      notifyListeners();
    }
  }
  
  void decreaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items.update(
          productId,
          (existingCartItem) => existingCartItem.copyWith(
            quantity: existingCartItem.quantity - 1,
          ),
        );
      } else {
        _items.remove(productId);
      }
      notifyListeners();
    }
  }
  
  void clearCart() {
    _items.clear();
    _voucherCode = null;
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => existingCartItem.copyWith(
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  void updateQuantity(String productId, int newQuantity) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (newQuantity > 0) {
      _items.update(
        productId,
        (existingCartItem) => existingCartItem.copyWith(
          quantity: newQuantity,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }
}
