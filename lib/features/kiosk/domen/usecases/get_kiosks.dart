import '../entities/kiosk.dart';
import '../repositories/kiosk_repository.dart';

/// Returns all kiosks sorted by district, then upazila.
class GetKiosks {
  const GetKiosks(this._repository);

  final KioskRepository _repository;

  Future<List<Kiosk>> call() async {
    final list = List<Kiosk>.of(await _repository.getKiosks());
    list.sort((a, b) {
      final d = a.district.toLowerCase().compareTo(b.district.toLowerCase());
      return d != 0 ? d : a.upazila.toLowerCase().compareTo(b.upazila.toLowerCase());
    });
    return list;
  }
}
