import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';

class ProductsDetailedScreen extends StatefulWidget {
  final Data findProduct;
  final Map<int, int> cartQuantities;

  const ProductsDetailedScreen({
    super.key,
    required this.findProduct,
    required this.cartQuantities,
  });

  @override
  State<ProductsDetailedScreen> createState() => _ProductsDetailedScreenState();
}

class _ProductsDetailedScreenState extends State<ProductsDetailedScreen> {
  @override
  Widget build(BuildContext context) {
    final product = widget.findProduct;
    final currentQty =
        product.id != null ? (widget.cartQuantities[product.id!] ?? 0) : 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name ?? 'Ürün Detayı'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst İkon / Görsel Kutusu
              Container(
                width: double.infinity,
                height: 240,
                color: const Color(0xFFF3F7F0),
                child: Center(
                  child: Text(
                    product.icon ?? '🌿',
                    style: const TextStyle(fontSize: 96),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (product.category != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F1E5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          product.category!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1B3B18),
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Text(
                      product.name ?? '',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Üretici: ${product.tagline ?? '-'} • Stok: ${product.stock ?? 0} ${product.unit ?? ''}',
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Ürün Açıklaması',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B3B18),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.description ?? '',
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: Color(0xFF374151),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${product.price ?? '0'} ₺ / ${product.unit ?? 'kg'}',
                          style: const TextStyle(
                            color: Color(0xFF2D5A27),
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (currentQty > 0)
                          Text(
                            'Sepette: $currentQty adet',
                            style: const TextStyle(
                              color: Color(0xFF2D5A27),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D5A27),
                        minimumSize: const Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        if (product.id == null) return;
                        setState(() {
                          widget.cartQuantities[product.id!] =
                              (widget.cartQuantities[product.id!] ?? 0) + 1;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} sepete eklendi'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: const Color(0xFF2D5A27),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_bag_outlined,
                          color: Colors.white),
                      label: const Text(
                        'Sepete Ekle',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
