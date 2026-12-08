import 'catalog_data_source.dart';

/// Temporary catalog provider. Replace through dependency injection when an
/// API or backend becomes available.
class MockCatalogDataSource implements CatalogDataSource {
  const MockCatalogDataSource();

  @override
  Future<Map<String, Object?>> fetchCatalog() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));

    return {
      'categories': [
        {
          'id': 'trays',
          'name_ar': 'صواني',
          'name_en': 'Trays',
          'artwork_key': 'tray',
        },
        {
          'id': 'savory',
          'name_ar': 'موالح',
          'name_en': 'Savory',
          'artwork_key': 'savory',
        },
        {
          'id': 'vine_leaves',
          'name_ar': 'ورق عنب',
          'name_en': 'Vine leaves',
          'artwork_key': 'leaves',
        },
        {
          'id': 'coffee_sweets',
          'name_ar': 'حلو قهوة',
          'name_en': 'Coffee sweets',
          'artwork_key': 'coffee',
        },
        {
          'id': 'cakes',
          'name_ar': 'كيك',
          'name_en': 'Cakes',
          'artwork_key': 'cake',
        },
        {
          'id': 'chocolate',
          'name_ar': 'شوكولا',
          'name_en': 'Chocolate',
          'artwork_key': 'chocolate',
        },
      ],
      'products': [
        {
          'id': 'mix_roll',
          'category_id': 'vine_leaves',
          'name_ar': 'ميكس رول',
          'name_en': 'Mix Roll',
          'description_ar': 'ورق عنب ليمون ودبس رمان مع ملفوف أحمر وأبيض.',
          'description_en':
              'Lemon and pomegranate vine leaves with red and white cabbage.',
          'price': 24.0,
          'artwork_key': 'leaves',
          'image_asset': 'assets/products/mix_roll.jpg',
          'is_featured': true,
        },
        {
          'id': 'vine_roll',
          'category_id': 'vine_leaves',
          'name_ar': 'ورق عنب رول',
          'name_en': 'Vine Leaves Roll',
          'description_ar': 'ليمون ودبس الرمان، 165 حبة.',
          'description_en': 'Lemon and pomegranate molasses, 165 pieces.',
          'price': 24.0,
          'artwork_key': 'roll',
          'image_asset': 'assets/products/vine_roll.jpg',
          'is_featured': true,
        },
        {
          'id': 'kubba_square',
          'category_id': 'savory',
          'name_ar': 'كبة سكوير',
          'name_en': 'Kubba Square',
          'description_ar': 'تشكيلة كبة فاخرة بتقديم مميز.',
          'description_en':
              'A premium kubba selection with elegant presentation.',
          'price': 21.0,
          'artwork_key': 'savory',
          'image_asset': 'assets/products/kubba_square.jpg',
          'is_featured': true,
        },
        {
          'id': 'savory_three',
          'category_id': 'savory',
          'name_ar': 'موالح 3',
          'name_en': 'Savory 3',
          'description_ar': 'تشكيلة موالح مناسبة للضيافة والمناسبات.',
          'description_en': 'A savory selection for gatherings and occasions.',
          'price': 24.0,
          'artwork_key': 'savory',
          'image_asset': 'assets/products/savory_three.jpg',
          'is_featured': true,
        },
        {
          'id': 'premium_tray',
          'category_id': 'trays',
          'name_ar': 'صحن ضيافة مميز',
          'name_en': 'Signature Hosting Tray',
          'description_ar': 'تشكيلة متوازنة جاهزة لضيافة أنيقة.',
          'description_en': 'A balanced selection made for elegant hosting.',
          'price': 37.0,
          'artwork_key': 'tray',
        },
        {
          'id': 'coffee_bites',
          'category_id': 'coffee_sweets',
          'name_ar': 'لقيمات القهوة',
          'name_en': 'Coffee Bites',
          'description_ar': 'قطع حلو صغيرة تكمل لحظات القهوة.',
          'description_en': 'Small sweet bites crafted for coffee moments.',
          'price': 18.0,
          'artwork_key': 'coffee',
        },
        {
          'id': 'mini_cake',
          'category_id': 'cakes',
          'name_ar': 'ميني كيك',
          'name_en': 'Mini Cake',
          'description_ar': 'كيكة ناعمة بتفاصيل بسيطة وأنيقة.',
          'description_en': 'A soft cake with simple, elegant details.',
          'price': 16.0,
          'artwork_key': 'cake',
        },
        {
          'id': 'chocolate_box',
          'category_id': 'chocolate',
          'name_ar': 'بوكس شوكولا',
          'name_en': 'Chocolate Box',
          'description_ar': 'تشكيلة شوكولا فاخرة للإهداء والضيافة.',
          'description_en':
              'A premium chocolate selection for gifting and hosting.',
          'price': 22.0,
          'artwork_key': 'chocolate',
          'image_asset': 'assets/products/chocolate_box.jpg',
        },
      ],
    };
  }
}
