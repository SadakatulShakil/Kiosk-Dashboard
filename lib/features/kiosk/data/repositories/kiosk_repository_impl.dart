import '../../domen/entities/kiosk.dart';
import '../../domen/repositories/kiosk_repository.dart';
import '../datasources/kiosk_remote_data_source.dart';

class KioskRepositoryImpl implements KioskRepository {
  KioskRepositoryImpl(this._remote);

  final KioskRemoteDataSource _remote;

  @override
  Future<List<Kiosk>> getKiosks() => _remote.fetchKiosks();
}
