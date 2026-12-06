class MockUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String countryCode;
  final bool isGuest;

  const MockUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.countryCode,
    this.isGuest = false,
  });
}

const mockGuestUser = MockUser(
  id: 'guest',
  name: 'زائر',
  email: '',
  phone: '',
  countryCode: 'EG',
  isGuest: true,
);

const mockSignedInUser = MockUser(
  id: 'user-001',
  name: 'عميل KYMEET',
  email: 'customer@kymeet.eg',
  phone: '+201000000000',
  countryCode: 'EG',
);
