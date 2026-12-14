import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/mini_cart_tile.dart';
import 'package:flutter_application_1/models/products_model.dart';

enum PaymentMethod { creditCard, cashOnDelivery }

enum DoorPaymentOption { cash, card }

class CartScreen extends StatefulWidget {
  final List<Data> allProduct;
  final Map<int, int> cartQuantities;

  const CartScreen({
    super.key,
    required this.cartQuantities,
    required this.allProduct,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  PaymentMethod _selectedPayment = PaymentMethod.creditCard;
  DoorPaymentOption _selectedDoorOption = DoorPaymentOption.cash;

  List<Data> get _cartProducts => widget.allProduct
      .where((p) => p.id != null && (widget.cartQuantities[p.id!] ?? 0) > 0)
      .toList();

  double get _totalPrice {
    double sum = 0;
    for (final item in _cartProducts) {
      final qty = widget.cartQuantities[item.id!] ?? 0;
      sum += item.numericPrice * qty;
    }
    return sum;
  }

  int get _totalItems =>
      widget.cartQuantities.values.fold(0, (sum, qty) => sum + qty);

  String get _paymentSummaryText {
    if (_selectedPayment == PaymentMethod.creditCard) {
      return 'Kredi Kartı ile Ödeme (Güvenli Demo Modu)';
    }
    return _selectedDoorOption == DoorPaymentOption.cash
        ? 'Kapıda Nakit ile Ödeme'
        : 'Kapıda Kart ile Ödeme';
  }

  void _completeOrder() {
    final totalStr = _totalPrice.toStringAsFixed(2);
    final methodStr = _paymentSummaryText;

    setState(() {
      widget.cartQuantities.clear();
    });

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Color(0xFF2D5A27), size: 28),
            SizedBox(width: 8),
            Text('Siparişiniz Alındı'),
          ],
        ),
        content: Text(
          'Taze yerel ürünleriniz hazırlanmaya başlandı.\n\n'
          'Ödeme Yöntemi: $methodStr\n'
          'Toplam Tutar: $totalStr ₺',
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D5A27),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('Alışverişe Dön'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProducts = _cartProducts;

    return Scaffold(
      appBar: AppBar(
        title: Text('Sepetim ($_totalItems Ürün)'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: cartProducts.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_bag_outlined,
                      size: 68, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Sepetiniz şu an boş',
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sepet Ürün Listesi
                  ...cartProducts.map((item) {
                    final qty = widget.cartQuantities[item.id!] ?? 1;
                    return MiniCartTile(
                      name: item.name ?? '',
                      tagline: item.tagline ?? '',
                      price: item.price ?? '0',
                      unit: item.unit ?? 'kg',
                      icon: item.icon ?? '🌿',
                      quantity: qty,
                      onIncrease: () {
                        setState(() {
                          widget.cartQuantities[item.id!] = qty + 1;
                        });
                      },
                      onDecrease: () {
                        setState(() {
                          if (qty > 1) {
                            widget.cartQuantities[item.id!] = qty - 1;
                          } else {
                            widget.cartQuantities.remove(item.id!);
                          }
                        });
                      },
                      onRemove: () {
                        setState(() {
                          widget.cartQuantities.remove(item.id!);
                        });
                      },
                    );
                  }),

                  const SizedBox(height: 16),

                  // Ödeme Seçenekleri Kartı
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5EAE3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Ödeme Yöntemi',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B3B18),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Seçenek 1: Kredi Kartı ile Ödeme
                        RadioListTile<PaymentMethod>(
                          contentPadding: EdgeInsets.zero,
                          activeColor: const Color(0xFF2D5A27),
                          title: const Text(
                            'Kredi Kartı ile Ödeme',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          value: PaymentMethod.creditCard,
                          groupValue: _selectedPayment,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedPayment = val);
                            }
                          },
                        ),

                        // Kredi Kartı Bilgileri (Güvenlik için kilitli / doldurulamaz)
                        if (_selectedPayment == PaymentMethod.creditCard) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F7F0),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: const Color(0xFFD5E2D0)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.lock_outline,
                                        size: 16, color: Color(0xFF2D5A27)),
                                    SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        'Güvenlik gereği kart bilgileri kilitlidir ve doldurulamaz.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1B3B18),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  enabled: false,
                                  readOnly: true,
                                  initialValue: 'Yerel Pazar Demo Kart',
                                  decoration: _lockedDecoration(
                                      'Kart Üzerindeki İsim'),
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  enabled: false,
                                  readOnly: true,
                                  initialValue: '•••• •••• •••• 0000',
                                  decoration:
                                      _lockedDecoration('Kart Numarası'),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        enabled: false,
                                        readOnly: true,
                                        initialValue: '12/28',
                                        decoration: _lockedDecoration(
                                            'Son Kullanma (AA/YY)'),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextFormField(
                                        enabled: false,
                                        readOnly: true,
                                        initialValue: '•••',
                                        decoration: _lockedDecoration('CVV'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],

                        // Seçenek 2: Kapıda Ödeme
                        RadioListTile<PaymentMethod>(
                          contentPadding: EdgeInsets.zero,
                          activeColor: const Color(0xFF2D5A27),
                          title: const Text(
                            'Kapıda Ödeme',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          value: PaymentMethod.cashOnDelivery,
                          groupValue: _selectedPayment,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedPayment = val);
                            }
                          },
                        ),

                        // Kapıda Ödeme Alt Seçenekleri (Nakit / Kart)
                        if (_selectedPayment == PaymentMethod.cashOnDelivery)
                          Container(
                            margin: const EdgeInsets.only(left: 16),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              children: [
                                RadioListTile<DoorPaymentOption>(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  activeColor: const Color(0xFF2D5A27),
                                  title: const Text(
                                    'Kapıda Nakit ile Ödeme',
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  secondary: const Icon(Icons.payments_outlined,
                                      size: 20, color: Color(0xFF2D5A27)),
                                  value: DoorPaymentOption.cash,
                                  groupValue: _selectedDoorOption,
                                  onChanged: (val) {
                                    if (val != null) {
                                      setState(
                                          () => _selectedDoorOption = val);
                                    }
                                  },
                                ),
                                RadioListTile<DoorPaymentOption>(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  activeColor: const Color(0xFF2D5A27),
                                  title: const Text(
                                    'Kapıda Kart ile Ödeme',
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  secondary: const Icon(
                                      Icons.credit_card_outlined,
                                      size: 20,
                                      color: Color(0xFF2D5A27)),
                                  value: DoorPaymentOption.card,
                                  groupValue: _selectedDoorOption,
                                  onChanged: (val) {
                                    if (val != null) {
                                      setState(
                                          () => _selectedDoorOption = val);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Sipariş Özeti ve Ödeme Butonu
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5EAE3)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Teslimat',
                                style: TextStyle(color: Colors.grey)),
                            const Text('Ücretsiz',
                                style: TextStyle(
                                    color: Color(0xFF2D5A27),
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const Divider(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Genel Toplam',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_totalPrice.toStringAsFixed(2)} ₺',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D5A27),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D5A27),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _completeOrder,
                          child: Text(
                            _selectedPayment == PaymentMethod.creditCard
                                ? 'Ödeme Yap (Demo)'
                                : 'Siparişi Tamamla',
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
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

  InputDecoration _lockedDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade200,
      suffixIcon: const Icon(Icons.lock, size: 16, color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    );
  }
}
