import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import '../pages/product_detail_page.dart';

class ItemsWidget extends StatefulWidget {
  const ItemsWidget({super.key});

  @override
  State<ItemsWidget> createState() => _ItemsWidgetState();
}

class _ItemsWidgetState extends State<ItemsWidget> {
  final List<Product> products = [
    Product(
      id: 'p1',
      name: 'Nike Air Max',
      description: 'Running shoes with Air cushioning',
      details:
          'Nike Air Max menawarkan bantalan responsif, desain modern, dan dukungan yang nyaman untuk lari harian dan gaya kasual.',
      price: 129.99,
      discount: '20%',
      image:
          'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80',
      rating: 4.5,
      isFavorite: false,
      brand: 'Nike',
      category: 'Olahraga',
      stock: 12,
      sizes: ['38', '39', '40', '41', '42'],
    ),
    Product(
      id: 'p2',
      name: 'Adidas Ultraboost',
      description: 'Responsive running shoes',
      details:
          'Ultraboost hadir dengan teknologi energi kembali yang lembut dan dukungan stabil untuk aktivitas olahraga dan sehari-hari.',
      price: 179.99,
      discount: '15%',
      image:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80',
      rating: 4.7,
      isFavorite: true,
      brand: 'Adidas',
      category: 'Olahraga',
      stock: 8,
      sizes: ['39', '40', '41', '42', '43'],
    ),
    Product(
      id: 'p3',
      name: 'Puma RS-X',
      description: 'Retro running sneakers',
      details:
          'Desain retro dengan bantalan empuk dan tampilan gaya yang cocok untuk outfit kasual dan santai.',
      price: 109.99,
      discount: '10%',
      image:
          'https://images.unsplash.com/photo-1595341888016-a392ef81b7de?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80',
      rating: 4.3,
      isFavorite: false,
      brand: 'Puma',
      category: 'Fashion',
      stock: 16,
      sizes: ['38', '39', '40', '41', '42'],
    ),
    Product(
      id: 'p4',
      name: 'Nike React',
      description: 'Lightweight running shoes',
      details:
          'Nike React ringan, lentur, dan ideal untuk latihan harian dengan kenyamanan maksimal di setiap langkah.',
      price: 149.99,
      discount: '25%',
      image:
          'https://images.unsplash.com/photo-1605408499393-79165b7e0e0f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80',
      rating: 4.8,
      isFavorite: true,
      brand: 'Nike',
      category: 'Olahraga',
      stock: 10,
      sizes: ['40', '41', '42', '43', '44'],
    ),
    Product(
      id: 'p5',
      name: 'Reebok Classic',
      description: 'Timeless leather sneakers',
      details:
          'Reebok Classic menghadirkan gaya vintage dengan kulit premium dan kenyamanan sepanjang hari untuk aktivitas kasual.',
      price: 99.99,
      discount: '10%',
      image:
          'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.4,
      isFavorite: false,
      brand: 'Reebok',
      category: 'Olahraga',
      stock: 14,
      sizes: ['38', '39', '40', '41', '42'],
    ),
    Product(
      id: 'p6',
      name: 'Vans Old Skool',
      description: 'Classic skate shoes',
      details:
          'Vans Old Skool dengan sol waffle ikonik, cocok untuk gaya kasual sehari-hari maupun aktivitas skate.',
      price: 79.99,
      discount: '15%',
      image:
          'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      isFavorite: false,
      brand: 'Vans',
      category: 'Fashion',
      stock: 20,
      sizes: ['38', '39', '40', '41', '42'],
    ),
    Product(
      id: 'p7',
      name: 'Smartphone Pro X',
      description: 'Flagship smartphone, 256GB',
      details:
          'Layar AMOLED 6.5", chipset kelas atas, dan kamera triple lens untuk hasil foto tajam di segala kondisi.',
      price: 899.0,
      discount: '5%',
      image:
          'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      isFavorite: false,
      brand: 'Nexo',
      category: 'HP',
      stock: 6,
      sizes: ['128GB', '256GB'],
    ),
    Product(
      id: 'p8',
      name: 'Wireless Headphone',
      description: 'Noise-cancelling over-ear',
      details:
          'Headphone nirkabel dengan peredam bising aktif dan baterai tahan hingga 30 jam pemakaian.',
      price: 149.0,
      discount: '20%',
      image:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.5,
      isFavorite: false,
      brand: 'SoundMax',
      category: 'Teknologi',
      stock: 18,
      sizes: ['Standard'],
    ),
    Product(
      id: 'p9',
      name: 'Laptop Ultra 14"',
      description: 'Slim laptop for work & study',
      details:
          'Laptop tipis dan ringan dengan performa cepat untuk produktivitas, cocok untuk kerja maupun kuliah.',
      price: 1199.0,
      discount: '8%',
      image:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.7,
      isFavorite: true,
      brand: 'Nexo',
      category: 'Teknologi',
      stock: 5,
      sizes: ['8GB/256GB', '16GB/512GB'],
    ),
    Product(
      id: 'p10',
      name: 'Sofa Minimalis',
      description: '2-seater fabric sofa',
      details:
          'Sofa minimalis dengan bahan kain lembut dan rangka kokoh, cocok untuk ruang tamu modern.',
      price: 349.0,
      discount: '12%',
      image:
          'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.3,
      isFavorite: false,
      brand: 'HomeCraft',
      category: 'Perabotan',
      stock: 4,
      sizes: ['Standard'],
    ),
    Product(
      id: 'p11',
      name: 'Meja Kerja Kayu',
      description: 'Wooden work desk',
      details:
          'Meja kerja berbahan kayu solid dengan desain simpel, cocok untuk ruang kerja atau belajar di rumah.',
      price: 189.0,
      discount: '10%',
      image:
          'https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.4,
      isFavorite: false,
      brand: 'HomeCraft',
      category: 'Perabotan',
      stock: 9,
      sizes: ['Standard'],
    ),
    Product(
      id: 'p12',
      name: 'Kopi Arabika Premium',
      description: 'Roasted coffee beans, 250g',
      details:
          'Biji kopi arabika pilihan dengan proses roasting medium, cocok untuk manual brew maupun espresso.',
      price: 12.99,
      discount: '0%',
      image:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.9,
      isFavorite: false,
      brand: 'Kopi Nusantara',
      category: 'Makanan',
      stock: 30,
      sizes: ['250g', '500g'],
    ),
  ];

  // Toggle favorite status
  void _toggleFavorite(int index) {
    setState(() {
      products[index].isFavorite = !products[index].isFavorite;
    });
  }

  // Add to cart function
  void _addToCart(BuildContext context, Product product) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${product.name} berhasil ditambahkan ke keranjang'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: Colors.white,
          onPressed: () {
            cartProvider.removeItem(product.id);
          },
        ),
      ),
    );

    cartProvider.addItem(
      product.id,
      product.name,
      product.price,
      product.image,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        return GridView.count(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          crossAxisCount: 2,
          childAspectRatio: 0.72,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (var product in products)
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      spreadRadius: 1,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Discount Badge and Favorite Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Discount Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B6B),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            product.discount,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Favorite Button
                        IconButton(
                          onPressed: () {
                            final index = products.indexOf(product);
                            if (index != -1) {
                              _toggleFavorite(index);
                            }
                          },
                          icon: Icon(
                            product.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: product.isFavorite
                                ? Colors.red
                                : const Color(0xFF4C53A5),
                          ),
                        ),
                      ],
                    ),

                    // Product Image
                    InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .push(
                          MaterialPageRoute(
                            builder: (context) => ProductDetailPage(product: product),
                          ),
                        )
                            .then((_) {
                          setState(() {});
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: product.image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 120,
                            placeholder: (context, url) => Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFF4C53A5),
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.grey[200],
                              child: const Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                                size: 40,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Product Name
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4C53A5),
                      ),
                    ),

                    // Product Description
                    Text(
                      product.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const Spacer(),

                    // Price and Add to Cart Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Rp${product.price.toStringAsFixed(0).replaceAllMapped(RegExp(r"(\d{1,3})(?=(\d{3})+(?!\d))"), (match) => '${match[1]}.')}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4C53A5),
                          ),
                        ),
                        InkWell(
                          onTap: () => _addToCart(context, product),
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: const Color(0xFF4C53A5),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withValues(alpha: 0.5),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.add_shopping_cart,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
