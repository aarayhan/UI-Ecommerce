import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'cart_item_card.dart';

class CartItemSamples extends StatefulWidget {
  const CartItemSamples({super.key});

  @override
  State<CartItemSamples> createState() => _CartItemSamplesState();
}

class _CartItemSamplesState extends State<CartItemSamples> {
  final _listKey = GlobalKey<AnimatedListState>();
  late CartProvider _cart;
  List<CartItem> _items = [];
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _cart = Provider.of<CartProvider>(context, listen: false);
      _items = _cart.items.values.toList();
      _cart.addListener(_onCartChanged);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _cart.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() {
    final newItems = _cart.items.values.toList();

    for (int i = _items.length - 1; i >= 0; i--) {
      final stillExists =
          newItems.any((e) => e.productId == _items[i].productId);
      if (!stillExists) {
        final removed = _items.removeAt(i);
        _listKey.currentState?.removeItem(
          i,
          (ctx, animation) => _buildAnimatedItem(removed, animation),
          duration: const Duration(milliseconds: 300),
        );
      }
    }

    for (final item in newItems) {
      final idx = _items.indexWhere((e) => e.productId == item.productId);
      if (idx == -1) {
        _items.add(item);
        _listKey.currentState?.insertItem(
          _items.length - 1,
          duration: const Duration(milliseconds: 300),
        );
      } else {
        _items[idx] = item;
      }
    }

    setState(() {});
  }

  Widget _buildAnimatedItem(CartItem item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: CartItemCard(
          productId: item.productId,
          title: item.title,
          price: item.price,
          imageUrl: item.imageUrl,
          quantity: item.quantity,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      return _buildEmptyCart(context);
    }

    return AnimatedList(
      key: _listKey,
      initialItemCount: _items.length,
      itemBuilder: (ctx, index, animation) {
        return _buildAnimatedItem(_items[index], animation);
      },
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Keranjang Kamu Kosong',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ayo mulai belanja!',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4C53A5),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              'Jelajahi Produk',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
