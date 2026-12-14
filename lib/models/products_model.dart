class ProductModel {
  String? status;
  Meta? meta;
  List<Data>? data;

  ProductModel({this.status, this.meta, this.data});

  ProductModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = <String, dynamic>{};
    map['status'] = status;
    if (meta != null) {
      map['meta'] = meta!.toJson();
    }
    if (data != null) {
      map['data'] = data!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Meta {
  String? title;
  String? description;
  int? count;

  Meta({this.title, this.description, this.count});

  Meta.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'count': count,
    };
  }
}

class Data {
  int? id;
  String? name;
  String? tagline; // Üretici / Çiftlik adı
  String? description;
  String? price;
  String? currency;
  String? image;
  String? category;
  String? unit;
  String? icon;
  int? stock;

  Data({
    this.id,
    this.name,
    this.tagline,
    this.description,
    this.price,
    this.currency = '₺',
    this.image = '',
    this.category,
    this.unit = 'kg',
    this.icon = '🌿',
    this.stock = 20,
  });

  double get numericPrice {
    if (price == null) return 0.0;
    final cleaned = price!.replaceAll(RegExp(r'[^0-9.,]'), '').replaceAll(',', '.');
    return double.tryParse(cleaned) ?? 0.0;
  }

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    tagline = json['tagline'];
    description = json['description'];
    price = json['price']?.toString();
    currency = json['currency'] ?? '₺';
    image = json['image'] ?? '';
    category = json['category'];
    unit = json['unit'] ?? 'kg';
    icon = json['icon'] ?? '🌿';
    stock = json['stock'] ?? 20;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'category': category,
      'unit': unit,
      'icon': icon,
      'stock': stock,
    };
  }
}
