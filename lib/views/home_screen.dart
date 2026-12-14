import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/product_cart_tile.dart';
import 'package:flutter_application_1/models/products_model.dart';
import 'package:flutter_application_1/services/api_service.dart';
import 'package:flutter_application_1/services/local_storege_services.dart';
import 'package:flutter_application_1/views/cart_screen.dart';
import 'package:flutter_application_1/views/login_screen.dart';
import 'package:flutter_application_1/views/products_detailed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();
  final LocalStoregeServices storage = LocalStoregeServices();

  List<Data> allProduct = [];
  bool isLoading = false;
  String errorMessage = '';
  String selectedCategory = 'Tümü';
  String searchQuery = '';
  String activeUsername = 'Misafir';

  // Ürün ID -> Adet şeklinde sepet yönetimi
  final Map<int, int> cartQuantities = {};

  int get totalCartCount =>
      cartQuantities.values.fold(0, (sum, qty) => sum + qty);

  List<Data> get filteredProducts {
    return allProduct.where((p) {
      final matchesCategory =
          selectedCategory == 'Tümü' || p.category == selectedCategory;
      final q = searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          (p.name ?? '').toLowerCase().contains(q) ||
          (p.tagline ?? '').toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> loadProducts() async {
    try {
      setState(() => isLoading = true);
      final allList = await apiService.fetchProducts();
      final savedUser = await storage.getData();
      setState(() {
        allProduct = allList.data ?? [];
        activeUsername = savedUser;
      });
    } catch (e) {
      setState(() => errorMessage = 'Ürünler yüklenirken bir hata oluştu.');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _addToCart(Data product) {
    if (product.id == null) return;
    setState(() {
      cartQuantities[product.id!] = (cartQuantities[product.id!] ?? 0) + 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} sepete eklendi'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF2D5A27),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = filteredProducts;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Üst Başlık & Profil / Sepet Butonları
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Yerel Pazar',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B3B18),
                        ),
                      ),
                      Text(
                        'Hoş geldin, $activeUsername • Üreticiden Sofraya',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Profil / Giriş',
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                          final updatedUser = await storage.getData();
                          setState(() => activeUsername = updatedUser);
                        },
                        icon: const Icon(
                          Icons.person_outline,
                          color: Color(0xFF2D5A27),
                        ),
                      ),
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          IconButton(
                            tooltip: 'Sepetim',
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CartScreen(
                                    cartQuantities: cartQuantities,
                                    allProduct: allProduct,
                                  ),
                                ),
                              );
                              setState(() {});
                            },
                            icon: const Icon(
                              Icons.shopping_bag_outlined,
                              color: Color(0xFF2D5A27),
                            ),
                          ),
                          if (totalCartCount > 0)
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2D5A27),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '$totalCartCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Arama Çubuğu
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5EAE3)),
                ),
                child: TextField(
                  onChanged: (val) => setState(() => searchQuery = val),
                  decoration: const InputDecoration(
                    hintText: 'Ürün veya üretici ara (ör. domates, bal)...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Color(0xFF2D5A27)),
                    contentPadding: EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Yerel Pazar Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B3B18), Color(0xFF2D5A27)],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Doğrudan Çiftçiden Taze Ürünler',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${allProduct.length} çeşit yerel ürün • Kapıda veya güvenli ödeme',
                            style: const TextStyle(
                              color: Color(0xFFDDECD9),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text('🌿', style: TextStyle(fontSize: 32)),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Kategori Filtreleri
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ApiService.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = ApiService.categories[index];
                    final isSelected = selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      selectedColor: const Color(0xFF2D5A27),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xFF1F2937),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => selectedCategory = cat),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Ürün Grid Listesi
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : errorMessage.isNotEmpty
                        ? Center(child: Text(errorMessage))
                        : visibleProducts.isEmpty
                            ? const Center(
                                child: Text(
                                  'Aramanıza uygun ürün bulunamadı.',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              )
                            : GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  childAspectRatio: 0.72,
                                ),
                                itemCount: visibleProducts.length,
                                itemBuilder: (context, index) {
                                  final findProduct = visibleProducts[index];
                                  return GestureDetector(
                                    onTap: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ProductsDetailedScreen(
                                            findProduct: findProduct,
                                            cartQuantities: cartQuantities,
                                          ),
                                        ),
                                      );
                                      setState(() {});
                                    },
                                    child: ProductCartTile(
                                      findProduct: findProduct,
                                      onQuickAdd: () => _addToCart(findProduct),
                                    ),
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
