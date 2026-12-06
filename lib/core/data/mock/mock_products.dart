// KYMEET Perfumes — Real product catalog from kymeet-perfumes.com
// البيانات مأخوذة من الموقع الرسمي: kymeet-perfumes.com
// الأسعار بالجنيه المصري (ج.م)

class MockProductCategory {
  final String id;
  final String nameAr;
  final String nameEn;
  final String imageUrl;
  final List<String> subcategories;

  const MockProductCategory({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.imageUrl,
    this.subcategories = const [],
  });
}

class MockProduct {
  final String id;
  final String titleAr;
  final String titleEn;
  final String categoryId;
  final String imageUrl;
  final double salePrice;
  final double originalPrice;
  final String descriptionAr;
  final double rating;
  final bool isFeatured;
  final bool isActive;

  const MockProduct({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.categoryId,
    required this.imageUrl,
    required this.salePrice,
    required this.originalPrice,
    required this.descriptionAr,
    required this.rating,
    this.isFeatured = false,
    this.isActive = true,
  });

  double get price => salePrice;
  String get category => categoryId;

  Map<String, dynamic> toJson() => {
    'id': id,
    'titleAr': titleAr,
    'titleEn': titleEn,
    'categoryId': categoryId,
    'imageUrl': imageUrl,
    'salePrice': salePrice,
    'originalPrice': originalPrice,
    'descriptionAr': descriptionAr,
    'rating': rating,
    'isFeatured': isFeatured,
    'isActive': isActive,
  };

  factory MockProduct.fromJson(Map<String, dynamic> j) => MockProduct(
    id: j['id'] as String,
    titleAr: j['titleAr'] as String,
    titleEn: j['titleEn'] as String,
    categoryId: j['categoryId'] as String,
    imageUrl: j['imageUrl'] as String,
    salePrice: (j['salePrice'] as num).toDouble(),
    originalPrice: (j['originalPrice'] as num).toDouble(),
    descriptionAr: j['descriptionAr'] as String,
    rating: (j['rating'] as num).toDouble(),
    isFeatured: j['isFeatured'] as bool? ?? false,
    isActive: j['isActive'] as bool? ?? true,
  );
}

// ─────────────────────────────────────────────────────────────
// تصنيفات بيوت العطر
// ─────────────────────────────────────────────────────────────
const mockProductCategories = [
  MockProductCategory(
    id: 'rayhaan',
    nameAr: 'RAYHAAN',
    nameEn: 'RAYHAAN',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959672_y.webp',
    subcategories: ['زهري', 'خشبي', 'عود', 'فانيلا'],
  ),
  MockProductCategory(
    id: 'gissah',
    nameAr: 'GISSAH',
    nameEn: 'GISSAH',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/KYMEET_perfume_bottle_product_shot_20261008192303-1.webp',
    subcategories: ['جريء', 'عصري', 'فاخر'],
  ),
  MockProductCategory(
    id: 'paris_corner',
    nameAr: 'PARIS CORNER',
    nameEn: 'PARIS CORNER',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1778625451618260830.jpg',
    subcategories: ['باريسي', 'فانيلا', 'عربي'],
  ),
  MockProductCategory(
    id: 'ibraq',
    nameAr: 'IBRAQ',
    nameEn: 'IBRAQ',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    subcategories: ['مسك', 'عنبر', 'عود', 'هدايا'],
  ),
  MockProductCategory(
    id: 'gift_sets',
    nameAr: 'مجموعات الهدايا',
    nameEn: 'Gift Sets',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
  ),
];

// ─────────────────────────────────────────────────────────────
// المنتجات — مأخوذة مباشرة من kymeet-perfumes.com
// ─────────────────────────────────────────────────────────────
const mockProducts = [

  // ════════════════════════════════════════
  // RAYHAAN — تركيبات زهرية منعشة وعود من قلب الخليج
  // ════════════════════════════════════════
  MockProduct(
    id: 'rayhaan-equinox',
    titleAr: 'RAYHAAN EQUINOX',
    titleEn: 'RAYHAAN EQUINOX',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959672_y.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN EQUINOX — تركيبة زهرية راقية من بيت RAYHAAN. وصل حديثاً إلى كيميت للعطور.',
    rating: 4.8,
    isFeatured: true,
  ),

  MockProduct(
    id: 'rayhaan-vanilla-vibe',
    titleAr: 'RAYHAAN VANILLA VIBE',
    titleEn: 'RAYHAAN VANILLA VIBE',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959671_y-552x552.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN VANILLA VIBE — أوتار فانيلية حالمة تمزج بين الحلاوة والأناقة.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'rayhaan-wolf',
    titleAr: 'RAYHAAN WOLF',
    titleEn: 'RAYHAAN WOLF',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959670_y-560x422.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN WOLF — جرأة وقوة في تركيبة رجالية مميزة. من أكثر عطور RAYHAAN مبيعاً.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'rayhaan-vantage',
    titleAr: 'RAYHAAN VANTAGE',
    titleEn: 'RAYHAAN VANTAGE',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1650,
    originalPrice: 1650,
    descriptionAr: 'عطر RAYHAAN VANTAGE — رؤية عطرية فريدة تجمع العود الخليجي بمسحة عصرية راقية.',
    rating: 4.7,
  ),

  MockProduct(
    id: 'rayhaan-italia',
    titleAr: 'RAYHAAN ITALIA',
    titleEn: 'RAYHAAN ITALIA',
    categoryId: 'rayhaan',
    imageUrl: 'https://files.easy-orders.net/1772748042263701180.jpg',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN ITALIA — اختيار كيميت. إلهام إيطالي بروح خليجية، تركيبة حيث تلتقي الأناقة بالأصالة.',
    rating: 4.8,
    isFeatured: true,
  ),

  MockProduct(
    id: 'rayhaan-aura',
    titleAr: 'RAYHAAN AURA',
    titleEn: 'RAYHAAN AURA',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN AURA — هالة عطرية تلفك برائحة زهرية منعشة تدوم طويلاً.',
    rating: 4.6,
  ),

  MockProduct(
    id: 'rayhaan-cedrus-blanc',
    titleAr: 'RAYHAAN CEDRUS BLANC',
    titleEn: 'RAYHAAN CEDRUS BLANC',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN CEDRUS BLANC — خشب الأرز الأبيض في تركيبة نقية تنعش الحواس.',
    rating: 4.7,
  ),

  MockProduct(
    id: 'rayhaan-nava-sol',
    titleAr: 'RAYHAAN NAVA SOL',
    titleEn: 'RAYHAAN NAVA SOL',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN NAVA SOL — شمس الصباح في زجاجة، تركيبة حيوية ومنعشة.',
    rating: 4.5,
  ),

  MockProduct(
    id: 'rayhaan-obsidian',
    titleAr: 'RAYHAAN OBSIDIAN',
    titleEn: 'RAYHAAN OBSIDIAN',
    categoryId: 'rayhaan',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر RAYHAAN OBSIDIAN — غموض وعمق في تركيبة شرقية داكنة وجذابة.',
    rating: 4.6,
  ),

  // ════════════════════════════════════════
  // IBRAQ — فن عربي أصيل — مسك وعنبر وتركيبات عود غنية
  // ════════════════════════════════════════
  MockProduct(
    id: 'ibraq-c2a',
    titleAr: 'C2A',
    titleEn: 'C2A',
    categoryId: 'ibraq',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر C2A من IBRAQ — الأكثر مبيعاً. تركيبة عصرية جريئة تجمع العنبر والمسك والخشب.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'ibraq-mini-musk',
    titleAr: 'ميني مسك',
    titleEn: 'Mini Musk',
    categoryId: 'ibraq',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 800,
    originalPrice: 800,
    descriptionAr: 'عطر ميني مسك من IBRAQ — الأكثر مبيعاً. مسك أبيض نقي في حجم مناسب للحمل اليومي.',
    rating: 4.8,
    isFeatured: true,
  ),

  MockProduct(
    id: 'ibraq-emerald-soul',
    titleAr: 'Emerald Soul Diamond',
    titleEn: 'Emerald Soul Diamond',
    categoryId: 'ibraq',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1350,
    originalPrice: 1350,
    descriptionAr: 'عطر Emerald Soul Diamond من IBRAQ — الأكثر مبيعاً. روح زمردية تلتمع كالألماس في تركيبة فاخرة.',
    rating: 4.8,
  ),

  MockProduct(
    id: 'ibraq-musk-powder',
    titleAr: 'مسك باودر',
    titleEn: 'Musk Powder',
    categoryId: 'ibraq',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1000,
    originalPrice: 1000,
    descriptionAr: 'عطر مسك باودر من IBRAQ — ناعومة بودرة المسك في تركيبة أنثوية حالمة.',
    rating: 4.7,
  ),

  MockProduct(
    id: 'ibraq-shape-moon-box',
    titleAr: 'IBRAQ SHAPE OF MOON BOX',
    titleEn: 'IBRAQ Shape of Moon Box',
    categoryId: 'gift_sets',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 4000,
    originalPrice: 4000,
    descriptionAr: 'مجموعة IBRAQ Shape of Moon — علبة هدية فاخرة بتصميم القمر. تشمل عدة عطور IBRAQ المميزة.',
    rating: 5.0,
    isFeatured: true,
  ),

  MockProduct(
    id: 'ibraq-arabian-tobacco',
    titleAr: 'Arabian Tobacco',
    titleEn: 'Arabian Tobacco',
    categoryId: 'ibraq',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1400,
    originalPrice: 1400,
    descriptionAr: 'عطر Arabian Tobacco من IBRAQ — دخانية راقية تمزج بين التبغ العربي والعود والعنبر.',
    rating: 4.6,
  ),

  // ════════════════════════════════════════
  // PARIS CORNER — أناقة باريسية بعمق عربي
  // ════════════════════════════════════════
  MockProduct(
    id: 'paris-perseviron',
    titleAr: 'PERSEVIRON',
    titleEn: 'PERSEVIRON',
    categoryId: 'paris_corner',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر PERSEVIRON من PARIS CORNER — استمرارية عطرية راقية بأوتار باريسية خالصة.',
    rating: 4.6,
  ),

  MockProduct(
    id: 'paris-eshal-vanilla',
    titleAr: 'ESHAL VANILLA',
    titleEn: 'ESHAL VANILLA',
    categoryId: 'paris_corner',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1400,
    originalPrice: 1400,
    descriptionAr: 'عطر ESHAL VANILLA من PARIS CORNER — فانيلا حريرية في قلب تركيبة فرنسية دافئة وحالمة.',
    rating: 4.7,
  ),

  MockProduct(
    id: 'paris-indomitable',
    titleAr: 'INDOMITABLE',
    titleEn: 'INDOMITABLE',
    categoryId: 'paris_corner',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1600,
    originalPrice: 1600,
    descriptionAr: 'عطر INDOMITABLE من PARIS CORNER — لا يقهر. تركيبة رجالية قوية ومثابرة تدوم طوال اليوم.',
    rating: 4.8,
    isFeatured: true,
  ),

  MockProduct(
    id: 'paris-december-vanilla',
    titleAr: 'DECEMBER VANILLA',
    titleEn: 'DECEMBER VANILLA',
    categoryId: 'paris_corner',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1780446874310276032.jpg',
    salePrice: 1400,
    originalPrice: 1400,
    descriptionAr: 'عطر DECEMBER VANILLA من PARIS CORNER — دفء فانيلا ديسمبر في تركيبة ترانيم الشتاء.',
    rating: 4.7,
  ),

  MockProduct(
    id: 'paris-fatal-embrace',
    titleAr: 'Fatal Embrace',
    titleEn: 'Fatal Embrace',
    categoryId: 'paris_corner',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1778625451618260830.jpg',
    salePrice: 1500,
    originalPrice: 1500,
    descriptionAr: 'عطر Fatal Embrace من PARIS CORNER — عناق قاتل من الورد والعنبر والمسك في تناغم مثالي.',
    rating: 4.8,
    isFeatured: true,
  ),

  // ════════════════════════════════════════
  // GISSAH — عطور عصرية جريئة بطابع فاخر
  // ════════════════════════════════════════
  MockProduct(
    id: 'gissah-rogue',
    titleAr: 'GISSAH ROGUE',
    titleEn: 'GISSAH ROGUE',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/KYMEET_perfume_bottle_product_shot_20261008192303-1.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH ROGUE — إصدار جديد. تمرد بأسلوب. تركيبة جريئة لمن يرفض المعتاد.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'gissah-oryx',
    titleAr: 'GISSAH ORYX',
    titleEn: 'GISSAH ORYX',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1772749318793339383.jpg',
    salePrice: 1900,
    originalPrice: 1900,
    descriptionAr: 'عطر GISSAH ORYX — إصدار جديد. إلهام الوعل العربي في تركيبة شرقية فاخرة.',
    rating: 4.7,
    isFeatured: true,
  ),

  MockProduct(
    id: 'gissah-nardo',
    titleAr: 'GISSAH NARDO',
    titleEn: 'GISSAH NARDO',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH NARDO — إصدار جديد. تركيبة معاصرة تجمع السبايك ناردوس مع العود والمسك.',
    rating: 4.6,
  ),

  MockProduct(
    id: 'gissah-sky',
    titleAr: 'GISSAH SKY',
    titleEn: 'GISSAH SKY',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 5300,
    originalPrice: 5300,
    descriptionAr: 'عطر GISSAH SKY — إصدار جديد. الأرقى في مجموعة GISSAH. سماء لا حدود لها من العطر الفاخر.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'gissah-oneonly',
    titleAr: 'GISSAH ONE&ONLY',
    titleEn: 'GISSAH ONE & ONLY',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH ONE&ONLY — إصدار جديد. لأنك الوحيد. تركيبة فريدة لا تتكرر.',
    rating: 4.8,
  ),

  MockProduct(
    id: 'gissah-la-luna',
    titleAr: 'GISSAH LA LUNA',
    titleEn: 'GISSAH LA LUNA',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH LA LUNA — إصدار جديد. القمر في تركيبة زهرية ليلية ساحرة.',
    rating: 4.9,
    isFeatured: true,
  ),

  MockProduct(
    id: 'gissah-hudson',
    titleAr: 'GISSAH HUDSON',
    titleEn: 'GISSAH HUDSON',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH HUDSON — إصدار جديد. روح هدسون الحرة في تركيبة مائية خشبية منعشة.',
    rating: 4.6,
  ),

  MockProduct(
    id: 'gissah-gala',
    titleAr: 'GISSAH GALA',
    titleEn: 'GISSAH GALA',
    categoryId: 'gissah',
    imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
    salePrice: 1999,
    originalPrice: 1999,
    descriptionAr: 'عطر GISSAH GALA — إصدار جديد. احتفالية عطرية بامتياز. التميز في كل مناسبة.',
    rating: 4.7,
    isFeatured: true,
  ),
];
