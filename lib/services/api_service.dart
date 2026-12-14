import 'package:flutter_application_1/models/products_model.dart';

class ApiService {
  static const List<String> categories = [
    'Tümü',
    'Sebze',
    'Meyve',
    'Süt & Kahvaltılık',
    'Bal & Reçel',
    'Zeytinyağı & Bakliyat',
    'Fırın & Unlu',
  ];

  Future<ProductModel> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 250));

    final List<Data> yerelPazarUrunleri = [
      // SEBZE (10 ürün)
      Data(id: 1, name: 'Köy Domatesi', tagline: 'Ahmet Amca Çiftliği', category: 'Sebze', price: '45', unit: 'kg', icon: '🍅', stock: 35, description: 'Tarlada güneşle olgunlaşmış, ince kabuklu ve yoğun aromalı günlük hasat köy domatesi.'),
      Data(id: 2, name: 'Çengelköy Salatalık', tagline: 'Yeşil Vadi Kooperatifi', category: 'Sebze', price: '38', unit: 'kg', icon: '🥒', stock: 28, description: 'Kütür kütür, ince kabuklu ve sabah erken saatlerde toplanmış taze salatalık.'),
      Data(id: 3, name: 'Kemer Patlıcan', tagline: 'Bereket Tarım', category: 'Sebze', price: '42', unit: 'kg', icon: '🍆', stock: 22, description: 'Közlemeye ve kızartmaya uygun, çekirdeksiz taze kemer patlıcan.'),
      Data(id: 4, name: 'Tatlı Sivri Biber', tagline: 'Ege Bahçeleri', category: 'Sebze', price: '48', unit: 'kg', icon: '🫑', stock: 30, description: 'Kahvaltılık ve yemeklik, doğal gübreyle yetiştirilmiş taze yeşil biber.'),
      Data(id: 5, name: 'Taze Havuç', tagline: 'Beypazarı Üreticisi', category: 'Sebze', price: '28', unit: 'kg', icon: '🥕', stock: 45, description: 'Topraktan yeni çıkarılmış, tatlı ve çıtır yerli havuç.'),
      Data(id: 6, name: 'Sarımsaklı Taze Patates', tagline: 'Ödemiş Çiftliği', category: 'Sebze', price: '26', unit: 'kg', icon: '🥔', stock: 60, description: 'Kızartma ve haşlamaya uygun ince kabuklu taze mahsul patates.'),
      Data(id: 7, name: 'Kuru Soğan', tagline: 'Polatlı Kooperatifi', category: 'Sebze', price: '22', unit: 'kg', icon: '🧅', stock: 70, description: 'Dayanıklı, acısı dengeli yerli yemeklik kuru soğan.'),
      Data(id: 8, name: 'Taşköprü Sarımsağı', tagline: 'Kastamonu Çiftliği', category: 'Sebze', price: '165', unit: 'kg', icon: '🧄', stock: 18, description: 'Coğrafi işaretli, yüksek aromalı ve uzun ömürlü yerli sarımsak.'),
      Data(id: 9, name: 'Taze Ispanak', tagline: 'Kuzey Tarım', category: 'Sebze', price: '35', unit: 'demet', icon: '🥬', stock: 25, description: 'Kumlu toprakta yetişmiş, yıkanmaya hazır körpe ıspanak yaprakları.'),
      Data(id: 10, name: 'Mısır Koçanı', tagline: 'Karadeniz Bahçesi', category: 'Sebze', price: '55', unit: '4 adet', icon: '🌽', stock: 20, description: 'Sütlü ve tatlı, haşlama ve közleme için taze yerli mısır.'),

      // MEYVE (10 ürün)
      Data(id: 11, name: 'Amasya Elması', tagline: 'Kuzey Bahçeleri', category: 'Meyve', price: '52', unit: 'kg', icon: '🍎', stock: 40, description: 'Kıtır kıtır dokulu, doğal kokulu misket Amasya elması.'),
      Data(id: 12, name: 'Deveci Armudu', tagline: 'Bursa Ovası', category: 'Meyve', price: '58', unit: 'kg', icon: '🍐', stock: 32, description: 'Sulu, iri ve tatlı yerli Deveci armudu.'),
      Data(id: 13, name: 'Osmanlı Çileği', tagline: 'Ereğli Üreticisi', category: 'Meyve', price: '95', unit: 'kg', icon: '🍓', stock: 16, description: 'Yoğun kokulu, küçük taneli ve reçellik/sofralık taze çilek.'),
      Data(id: 14, name: 'Napolyon Kiraz', tagline: 'Isparta Bahçesi', category: 'Meyve', price: '110', unit: 'kg', icon: '🍒', stock: 14, description: 'İri taneli, koyu kırmızı ve sulu dalından kiraz.'),
      Data(id: 15, name: 'Finike Portakalı', tagline: 'Akdeniz Narenciye', category: 'Meyve', price: '36', unit: 'kg', icon: '🍊', stock: 50, description: 'İnce kabuklu, bol sulu ve C vitamini deposu Finike portakalı.'),
      Data(id: 16, name: 'Yataklı Limon', tagline: 'Mersin Bahçeleri', category: 'Meyve', price: '40', unit: 'kg', icon: '🍋', stock: 42, description: 'Doğal kokulu, bol sulu taze yataklı limon.'),
      Data(id: 17, name: 'Çekirdeksiz Üzüm', tagline: 'Manisa Bağları', category: 'Meyve', price: '65', unit: 'kg', icon: '🍇', stock: 24, description: 'Sultaniye cinsi, bal tadında çekirdeksiz beyaz üzüm.'),
      Data(id: 18, name: 'Bursa Şeftalisi', tagline: 'Uludağ Etekleri', category: 'Meyve', price: '68', unit: 'kg', icon: '🍑', stock: 22, description: 'Yumuşak dokulu, mis kokulu ve sulu yarma şeftali.'),
      Data(id: 19, name: 'Anamur Muzu', tagline: 'Toros Sera', category: 'Meyve', price: '75', unit: 'kg', icon: '🍌', stock: 26, description: 'Yerli üretim, kimyasal sarartıcı kullanılmamış tatlı Anamur muzu.'),
      Data(id: 20, name: 'Hicaz Narı', tagline: 'Antalya Çiftliği', category: 'Meyve', price: '49', unit: 'kg', icon: '🫐', stock: 30, description: 'Mayhoş tatlı dengeli, koyu taneli ve bol sulu Hicaz narı.'),

      // SÜT & KAHVALTILIK (9 ürün)
      Data(id: 21, name: 'Ezine Keçi Peyniri', tagline: 'Trakya Mandırası', category: 'Süt & Kahvaltılık', price: '240', unit: 'kg', icon: '🧀', stock: 18, description: 'Kaz Dağları meralarından gelen keçi sütüyle olgunlaştırılmış tam yağlı peynir.'),
      Data(id: 22, name: 'Kars Eski Kaşar', tagline: 'Doğu Yaylaları', category: 'Süt & Kahvaltılık', price: '310', unit: 'kg', icon: '🧀', stock: 12, description: 'En az 6 ay dinlendirilmiş, yoğun aromalı geleneksel eski kaşar.'),
      Data(id: 23, name: 'Çiftlik Çiğ Süt', tagline: 'Bozkır Mandıra', category: 'Süt & Kahvaltılık', price: '45', unit: 'litre', icon: '🥛', stock: 30, description: 'Günlük sağım, soğuk zincirle korunan tam yağlı doğal inek sütü.'),
      Data(id: 24, name: 'Köy Tereyağı', tagline: 'Trabzon Yaylası', category: 'Süt & Kahvaltılık', price: '360', unit: 'kg', icon: '🧈', stock: 15, description: 'Yayık usulü üretilmiş, katkısız ve mis kokulu tuzsuz köy tereyağı.'),
      Data(id: 25, name: 'Gezen Tavuk Yumurtası', tagline: 'Doğal Kümes', category: 'Süt & Kahvaltılık', price: '135', unit: '15li', icon: '🥚', stock: 40, description: 'Doğal yemle beslenen serbest gezen tavukların taze köy yumurtası.'),
      Data(id: 26, name: 'Gemlik Siyah Zeytin', tagline: 'Marmara Kooperatifi', category: 'Süt & Kahvaltılık', price: '195', unit: 'kg', icon: '🫒', stock: 25, description: 'Az tuzlu, ince kabuklu ve etli doğal sele siyah zeytin.'),
      Data(id: 27, name: 'Kırma Yeşil Zeytin', tagline: 'Hatay Bahçeleri', category: 'Süt & Kahvaltılık', price: '175', unit: 'kg', icon: '🫒', stock: 22, description: 'Limon ve kekikle salamura edilmiş çıtır yeşil zeytin.'),
      Data(id: 28, name: 'Süzme Köy Yoğurdu', tagline: 'Anadolu Mandıra', category: 'Süt & Kahvaltılık', price: '95', unit: 'kg', icon: '🥣', stock: 20, description: 'Taş fırınlanmış süt ile mayalanmış kıvamlı ev tipi süzme yoğurt.'),
      Data(id: 29, name: 'Manda Kaymağı', tagline: 'Afyon Çiftliği', category: 'Süt & Kahvaltılık', price: '280', unit: '500 gr', icon: '🥛', stock: 10, description: 'Bal ile uyumlu, yoğun kıvamlı taze Afyon manda kaymağı.'),

      // BAL & REÇEL (8 ürün)
      Data(id: 30, name: 'Doğal Çiçek Balı', tagline: 'Toros Arıcılık', category: 'Bal & Reçel', price: '320', unit: 'kavanoz', icon: '🍯', stock: 16, description: 'Yüksek rakımlı yaylalardan süzülmüş şeker ilavesiz ham çiçek balı.'),
      Data(id: 31, name: 'Kestane Balı', tagline: 'Artvin Arıcıları', category: 'Bal & Reçel', price: '490', unit: 'kavanoz', icon: '🍯', stock: 9, description: 'Keskin aromalı, koyu renkli ve yüksek antioksidanlı saf kestane balı.'),
      Data(id: 32, name: 'Çam Balı', tagline: 'Muğla Arıcılık', category: 'Bal & Reçel', price: '295', unit: 'kavanoz', icon: '🍯', stock: 18, description: 'Marmaris çam ormanlarından elde edilen kıvamlı doğal çam balı.'),
      Data(id: 33, name: 'Ev Yapımı Çilek Reçeli', tagline: 'Kadın Kooperatifi', category: 'Bal & Reçel', price: '125', unit: 'kavanoz', icon: '🍓', stock: 24, description: 'Bütün taneli, odun ateşinde pancar şekeriyle kaynatılmış ev reçeli.'),
      Data(id: 34, name: 'Vişne Reçeli', tagline: 'Afyon Mutfağı', category: 'Bal & Reçel', price: '130', unit: 'kavanoz', icon: '🍒', stock: 20, description: 'Mayhoş tadıyla kahvaltıların vazgeçilmezi geleneksel vişne reçeli.'),
      Data(id: 35, name: 'Turunç Reçeli', tagline: 'Antalya Kooperatifi', category: 'Bal & Reçel', price: '140', unit: 'kavanoz', icon: '🍊', stock: 15, description: 'El emeği ile sarılıp tatlandırılmış geleneksel Antalya turunç reçeli.'),
      Data(id: 36, name: 'Üzüm Pekmezi', tagline: 'Zile Bağları', category: 'Bal & Reçel', price: '155', unit: 'kavanoz', icon: '🍇', stock: 22, description: 'Katkısız, doğal beyaz veya siyah üzümden kaynatılmış enerji kaynağı pekmez.'),
      Data(id: 37, name: 'Çifte Kavrulmuş Tahin', tagline: 'Bozkır Değirmeni', category: 'Bal & Reçel', price: '185', unit: 'kavanoz', icon: '🥜', stock: 19, description: 'Taş değirmende öğütülmüş yerli susamdan katkısız tahin.'),

      // ZEYTİNYAĞI & BAKLİYAT (8 ürün)
      Data(id: 38, name: 'Soğuk Sıkım Zeytinyağı', tagline: 'Ayvalık Zeytinliği', category: 'Zeytinyağı & Bakliyat', price: '410', unit: 'litre', icon: '🫒', stock: 25, description: '0.4 asit oranlı, erken hasat soğuk sıkım natürel sızma zeytinyağı.'),
      Data(id: 39, name: 'Taş Baskı Zeytinyağı', tagline: 'Milas Kooperatifi', category: 'Zeytinyağı & Bakliyat', price: '390', unit: 'litre', icon: '🫒', stock: 18, description: 'Geleneksel taş baskı yöntemiyle sıkılmış meyvemsi zeytinyağı.'),
      Data(id: 40, name: 'Köy Bulguru (Pilavlık)', tagline: 'Konya Ovası', category: 'Zeytinyağı & Bakliyat', price: '48', unit: 'kg', icon: '🌾', stock: 40, description: 'Sert durum buğdayından taş değirmende kırılmış iri pilavlık bulgur.'),
      Data(id: 41, name: 'Kırmızı Mercimek', tagline: 'Güneydoğu Tarım', category: 'Zeytinyağı & Bakliyat', price: '56', unit: 'kg', icon: '🫘', stock: 35, description: 'Çabuk pişen, yüksek proteinli yerli mahsul kırmızı mercimek.'),
      Data(id: 42, name: 'Koçbaşı Nohut', tagline: 'Kırşehir Çiftliği', category: 'Zeytinyağı & Bakliyat', price: '72', unit: 'kg', icon: '🫘', stock: 30, description: 'İri taneli, kabuk atmayan lezzetli yerli nohut.'),
      Data(id: 43, name: 'İspir Kuru Fasulye', tagline: 'Erzurum Üreticisi', category: 'Zeytinyağı & Bakliyat', price: '115', unit: 'kg', icon: '🫘', stock: 22, description: 'İnce kabuklu, dağılmadan lokum gibi pişen şeker fasulye.'),
      Data(id: 44, name: 'Siyez Bulguru', tagline: 'Kastamonu Miras', category: 'Zeytinyağı & Bakliyat', price: '95', unit: 'kg', icon: '🌾', stock: 20, description: '10 bin yıllık atalık tohumdan elde edilen düşük glisemik indeksli bulgur.'),
      Data(id: 45, name: 'Osmancık Pirinç', tagline: 'Edirne Çeltik', category: 'Zeytinyağı & Bakliyat', price: '78', unit: 'kg', icon: '🍚', stock: 38, description: 'Tane tane dökülen, yerli üretim Osmancık pilavlık pirinç.'),

      // FIRIN & UNLU MAMULLER (7 ürün -> Toplam 52 ürün!)
      Data(id: 46, name: 'Ekşi Mayalı Köy Ekmeği', tagline: 'Taş Fırın Konağı', category: 'Fırın & Unlu', price: '65', unit: 'adet', icon: '🍞', stock: 18, description: '24 saat soğuk fermantasyonla odun ateşinde pişmiş ekşi mayalı ekmek.'),
      Data(id: 47, name: 'Tam Buğday Yufka', tagline: 'Anadolu Kadınları', category: 'Fırın & Unlu', price: '85', unit: '5 adet', icon: '🫓', stock: 20, description: 'Saç üzerinde pişirilmiş, böreklik ve dürüm için el açması köy yufkası.'),
      Data(id: 48, name: 'Ev Yapımı Tarhana', tagline: 'Uşak Mutfağı', category: 'Fırın & Unlu', price: '145', unit: 'kg', icon: '🥣', stock: 24, description: 'Yoğurt, kapya biber ve nane ile yoğrulup gölgede kurutulmuş köy tarhanası.'),
      Data(id: 49, name: 'Köy Eriştesi', tagline: 'Bolu Mutfağı', category: 'Fırın & Unlu', price: '110', unit: 'kg', icon: '🍝', stock: 26, description: 'Köy yumurtası ve sütüyle kesilmiş geleneksel ev eriştesi.'),
      Data(id: 50, name: 'Siyez Unu', tagline: 'Taş Değirmen', category: 'Fırın & Unlu', price: '75', unit: 'kg', icon: '🌾', stock: 30, description: 'Atalık siyez buğdayından kepeği ayrılmadan öğütülmüş doğal un.'),
      Data(id: 51, name: 'Cevizli Baklava Yufkası', tagline: 'Gaziantep Usta', category: 'Fırın & Unlu', price: '120', unit: 'paket', icon: '🥐', stock: 14, description: 'İncecik açılmış, çıtır çıtır ev baklavası için hazır taze yufka.'),
      Data(id: 52, name: 'Kurutulmuş Kayseri Mantısı', tagline: 'Erciyes Mutfağı', category: 'Fırın & Unlu', price: '230', unit: 'kg', icon: '🥟', stock: 16, description: 'El emeğiyle sıkılmış, bol kıymalı geleneksel Kayseri mantısı.'),
    ];

    return ProductModel(
      status: 'success',
      meta: Meta(
        title: 'Yerel Pazar Ürün Kataloğu',
        description: 'Üreticiden sofraya 52 doğal ürün',
        count: yerelPazarUrunleri.length,
      ),
      data: yerelPazarUrunleri,
    );
  }
}
