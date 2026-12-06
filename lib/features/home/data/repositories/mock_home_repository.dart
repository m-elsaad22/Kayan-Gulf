import '../../../../core/services/admin_data_service.dart';
import '../../data/models/home_models.dart';
import 'home_repository.dart';

/// Local mock implementation — swap for [RemoteHomeRepository] when API is ready.
class MockHomeRepository implements HomeRepository {
  const MockHomeRepository();

  @override
  Future<HomeData> getHomeData() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _buildHomeData();
  }
}

HomeData _buildHomeData() {
  final admin = AdminDataService.instance;
  final bannerUrls = admin.getBannerUrls();
  final banners = bannerUrls.isEmpty
      ? [
          const BannerModel(
            id: '1',
            imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959672_y.webp',
            titleAr: 'RAYHAAN — وصل حديثاً',
            titleEn: 'RAYHAAN — New Arrivals',
            actionRoute: '/shop/category/rayhaan',
          ),
          const BannerModel(
            id: '2',
            imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/KYMEET_perfume_bottle_product_shot_20261008192303-1.webp',
            titleAr: 'GISSAH — إصدارات جديدة',
            titleEn: 'GISSAH — New Editions',
            actionRoute: '/shop/category/gissah',
          ),
          const BannerModel(
            id: '3',
            imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1778625451618260830.jpg',
            titleAr: 'PARIS CORNER — أناقة باريسية',
            titleEn: 'PARIS CORNER — Parisian Elegance',
            actionRoute: '/shop/category/paris_corner',
          ),
        ]
      : bannerUrls.asMap().entries.map((e) => BannerModel(
            id: 'b${e.key}',
            imageUrl: e.value,
            titleAr: admin.getSettings().welcomeOfferText,
            titleEn: admin.getAppName(),
            actionRoute: '/shop',
          )).toList();

  return HomeData(
    banners: banners,
    ecommerceCategories: const [
      CategoryModel(id: '1', slug: 'rayhaan', nameAr: 'RAYHAAN', nameEn: 'RAYHAAN', color: '#0D1B3E'),
      CategoryModel(id: '2', slug: 'gissah', nameAr: 'GISSAH', nameEn: 'GISSAH', color: '#162648'),
      CategoryModel(id: '3', slug: 'paris_corner', nameAr: 'PARIS CORNER', nameEn: 'PARIS CORNER', color: '#C9A030'),
      CategoryModel(id: '4', slug: 'ibraq', nameAr: 'IBRAQ', nameEn: 'IBRAQ', color: '#1A3060'),
      CategoryModel(id: '5', slug: 'gift_sets', nameAr: 'مجموعات هدايا', nameEn: 'Gift Sets', color: '#9E7920'),
    ],
    serviceCategories: const [
      CategoryModel(id: 's1', slug: 'plumbing', nameAr: 'سباكة', nameEn: 'Plumbing', color: '#3B82F6'),
      CategoryModel(id: 's2', slug: 'electrical', nameAr: 'كهرباء', nameEn: 'Electrical', color: '#F59E0B', isEmergency: true),
      CategoryModel(id: 's3', slug: 'ac', nameAr: 'تكييف', nameEn: 'AC', color: '#06B6D4'),
      CategoryModel(id: 's4', slug: 'cleaning', nameAr: 'تنظيف', nameEn: 'Cleaning', color: '#10B981'),
      CategoryModel(id: 's5', slug: 'painting', nameAr: 'دهان', nameEn: 'Painting', color: '#8B5CF6'),
      CategoryModel(id: 's6', slug: 'movers', nameAr: 'نقل عفش', nameEn: 'Movers', color: '#F97316'),
    ],
    flashDeals: const [
      ProductCardModel(id: 'rayhaan-wolf', slug: 'rayhaan-wolf', nameAr: 'RAYHAAN WOLF', nameEn: 'RAYHAAN WOLF',
        price: 1500, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959670_y-560x422.webp',
        rating: 4.9, reviewCount: 128, hasFlashDeal: true, stock: 15),
      ProductCardModel(id: 'gissah-rogue', slug: 'gissah-rogue', nameAr: 'GISSAH ROGUE', nameEn: 'GISSAH ROGUE',
        price: 1999, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/KYMEET_perfume_bottle_product_shot_20261008192303-1.webp',
        rating: 4.9, reviewCount: 94, hasFlashDeal: true, stock: 8),
      ProductCardModel(id: 'paris-fatal-embrace', slug: 'paris-fatal-embrace', nameAr: 'Fatal Embrace', nameEn: 'Fatal Embrace',
        price: 1500, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1778625451618260830.jpg',
        rating: 4.8, reviewCount: 76, hasFlashDeal: true, stock: 12),
      ProductCardModel(id: 'ibraq-c2a', slug: 'ibraq-c2a', nameAr: 'C2A', nameEn: 'C2A',
        price: 1500, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.9, reviewCount: 203, hasFlashDeal: true, stock: 20),
      ProductCardModel(id: 'gissah-la-luna', slug: 'gissah-la-luna', nameAr: 'GISSAH LA LUNA', nameEn: 'GISSAH LA LUNA',
        price: 1999, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.9, reviewCount: 87, hasFlashDeal: true, stock: 7),
      ProductCardModel(id: 'rayhaan-italia', slug: 'rayhaan-italia', nameAr: 'RAYHAAN ITALIA', nameEn: 'RAYHAAN ITALIA',
        price: 1500, imageUrl: 'https://files.easy-orders.net/1772748042263701180.jpg',
        rating: 4.8, reviewCount: 112, hasFlashDeal: true, isFeatured: true, stock: 18),
    ],
    featuredProducts: const [
      ProductCardModel(id: 'rayhaan-equinox', slug: 'rayhaan-equinox', nameAr: 'RAYHAAN EQUINOX', nameEn: 'RAYHAAN EQUINOX',
        price: 1500, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959672_y.webp',
        rating: 4.8, reviewCount: 95, isFeatured: true),
      ProductCardModel(id: 'rayhaan-vanilla-vibe', slug: 'rayhaan-vanilla-vibe', nameAr: 'RAYHAAN VANILLA VIBE', nameEn: 'RAYHAAN VANILLA VIBE',
        price: 1500, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/11/photo_5782675209662959671_y-552x552.webp',
        rating: 4.9, reviewCount: 143, isFeatured: true),
      ProductCardModel(id: 'gissah-oryx', slug: 'gissah-oryx', nameAr: 'GISSAH ORYX', nameEn: 'GISSAH ORYX',
        price: 1900, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1772749318793339383.jpg',
        rating: 4.7, reviewCount: 68, isFeatured: true),
      ProductCardModel(id: 'ibraq-mini-musk', slug: 'ibraq-mini-musk', nameAr: 'ميني مسك', nameEn: 'Mini Musk',
        price: 800, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.8, reviewCount: 251, isFeatured: true),
      ProductCardModel(id: 'ibraq-shape-moon-box', slug: 'ibraq-shape-moon-box', nameAr: 'IBRAQ SHAPE OF MOON BOX', nameEn: 'IBRAQ Shape of Moon Box',
        price: 4000, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 5.0, reviewCount: 42, isFeatured: true),
      ProductCardModel(id: 'paris-december-vanilla', slug: 'paris-december-vanilla', nameAr: 'DECEMBER VANILLA', nameEn: 'DECEMBER VANILLA',
        price: 1400, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1780446874310276032.jpg',
        rating: 4.7, reviewCount: 89, isFeatured: true),
    ],
    recommendations: const [
      ProductCardModel(id: 'rayhaan-vantage', slug: 'rayhaan-vantage', nameAr: 'RAYHAAN VANTAGE', nameEn: 'RAYHAAN VANTAGE',
        price: 1650, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.7, reviewCount: 61),
      ProductCardModel(id: 'gissah-sky', slug: 'gissah-sky', nameAr: 'GISSAH SKY', nameEn: 'GISSAH SKY',
        price: 5300, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.9, reviewCount: 33),
      ProductCardModel(id: 'paris-indomitable', slug: 'paris-indomitable', nameAr: 'INDOMITABLE', nameEn: 'INDOMITABLE',
        price: 1600, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.8, reviewCount: 55),
      ProductCardModel(id: 'ibraq-arabian-tobacco', slug: 'ibraq-arabian-tobacco', nameAr: 'Arabian Tobacco', nameEn: 'Arabian Tobacco',
        price: 1400, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.6, reviewCount: 78),
      ProductCardModel(id: 'gissah-gala', slug: 'gissah-gala', nameAr: 'GISSAH GALA', nameEn: 'GISSAH GALA',
        price: 1999, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.7, reviewCount: 44),
      ProductCardModel(id: 'paris-eshal-vanilla', slug: 'paris-eshal-vanilla', nameAr: 'ESHAL VANILLA', nameEn: 'ESHAL VANILLA',
        price: 1400, imageUrl: 'https://kymeet-perfumes.com/wp-content/uploads/2026/10/1011280400.png_20261008192303.webp',
        rating: 4.7, reviewCount: 67),
    ],
    featuredServices: List.generate(4, (i) => ServiceCardModel(
      id: 'svc$i',
      slug: 'service-$i',
      nameAr: ['تركيب تكييف', 'تسليك مجاري', 'دهان منزل', 'نظافة شاملة'][i],
      nameEn: ['AC Installation', 'Drain Cleaning', 'House Painting', 'Deep Cleaning'][i],
      basePrice: [150, 80, 500, 200][i].toDouble(),
      imageUrl: 'https://picsum.photos/300/200?random=${i + 40}',
      rating: 4.3 + i * 0.1,
      bookingCount: 200 + i * 50,
      categoryNameAr: ['تكييف', 'سباكة', 'دهان', 'تنظيف'][i],
    )),
    recentAds: List.generate(6, (i) => AdCardModel(
      id: 'ad$i',
      slug: 'ad-$i',
      title: ['آيفون ١٥ برو', 'سيارة كامري', 'شقة للإيجار', 'أريكة جديدة', 'لابتوب ديل', 'دراجة هوائية'][i],
      price: [3200, 45000, 3500, 800, 1200, 350][i].toDouble(),
      imageUrl: 'https://picsum.photos/300/200?random=${i + 50}',
      city: ['الرياض', 'جدة', 'أبوظبي', 'دبي', 'الدوحة', 'الرياض'][i],
      createdAt: DateTime.now().subtract(Duration(hours: i * 3 + 1)),
      isBoosted: i % 3 == 0,
    )),
  );
}
