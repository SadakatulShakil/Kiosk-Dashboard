/// Pure domain entity — no JSON / framework knowledge.
class Kiosk {
  const Kiosk({
    required this.id,
    required this.district,
    required this.upazila,
    required this.authorizedPerson,
    required this.phone,
    required this.url,
    required this.isActive,
    this.lat,
    this.lon,
  });

  final String id;
  final String district;
  final String upazila;
  final String authorizedPerson;
  final String phone;
  final String url;
  final bool isActive;
  final double? lat;
  final double? lon;

  bool get hasPhone => phone.trim().isNotEmpty;
  bool get hasPerson => authorizedPerson.trim().isNotEmpty;
  bool get hasUrl => url.trim().isNotEmpty;
}
