import '../entities/kiosk.dart';

/// Contract the domain depends on. Implemented in the data layer.
abstract class KioskRepository {
  Future<List<Kiosk>> getKiosks();
}
