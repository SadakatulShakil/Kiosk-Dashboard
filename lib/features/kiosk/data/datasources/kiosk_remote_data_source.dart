import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/network_exceptions.dart';
import '../models/kiosk_model.dart';

abstract class KioskRemoteDataSource {
  Future<List<KioskModel>> fetchKiosks();
}

class KioskRemoteDataSourceImpl implements KioskRemoteDataSource {
  KioskRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<KioskModel>> fetchKiosks() async {
    final res = await _client.get(ApiEndpoints.kioskList);

    // The API returns a bare JSON array; also accept {data: [...]} just in case.
    final dynamic raw = res is Map ? (res['data'] ?? res['result'] ?? res['list']) : res;
    if (raw is! List) {
      throw const NetworkException('Unexpected data format from the server.');
    }
    return raw
        .whereType<Map>()
        .map((e) => KioskModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
