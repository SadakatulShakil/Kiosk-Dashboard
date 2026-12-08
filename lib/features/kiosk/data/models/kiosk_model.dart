import '../../domen/entities/kiosk.dart';

class KioskModel extends Kiosk {
  const KioskModel({
    required super.id,
    required super.district,
    required super.upazila,
    required super.authorizedPerson,
    required super.phone,
    required super.url,
    required super.isActive,
    super.lat,
    super.lon,
  });

  static String _s(dynamic v) => (v ?? '').toString().trim();

  factory KioskModel.fromJson(Map<String, dynamic> json) => KioskModel(
        id: _s(json['id']),
        district: _s(json['district']),
        upazila: _s(json['upazila']),
        authorizedPerson: _s(json['authorized_person']),
        phone: _s(json['authorized_person_number']),
        url: _s(json['url']),
        isActive: _s(json['status']) == '1' || json['status'] == true,
        lat: double.tryParse(_s(json['lat'])),
        lon: double.tryParse(_s(json['lon'])),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'district': district,
        'upazila': upazila,
        'authorized_person': authorizedPerson,
        'authorized_person_number': phone,
        'lat': lat?.toString(),
        'lon': lon?.toString(),
        'url': url,
        'status': isActive ? 1 : 0,
      };
}
