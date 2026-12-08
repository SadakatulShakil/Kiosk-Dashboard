import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'network_exceptions.dart';

/// Thin singleton around `http` that turns every failure into a
/// [NetworkException] with a message the UI can show directly.
class ApiClient {
  ApiClient._();
  static final ApiClient _instance = ApiClient._();
  factory ApiClient() => _instance;

  final http.Client _client = http.Client();
  static const _timeout = Duration(seconds: 30);

  Map<String, String> get _headers => {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Accept-Language': Get.locale?.languageCode ?? 'en',
      };

  Future<dynamic> get(String url, {Map<String, String>? query}) async {
    final uri = Uri.parse(url).replace(queryParameters: query);
    try {
      final res = await _client.get(uri, headers: _headers).timeout(_timeout);
      return _handle(res);
    } on SocketException {
      throw const NetworkException(
          'No internet connection. Please check your network and try again.');
    } on TimeoutException {
      throw const NetworkException(
          'The server is taking too long to respond. Please try again.');
    } on HandshakeException {
      throw const NetworkException('Secure connection to the server failed.');
    } on NetworkException {
      rethrow;
    } catch (_) {
      throw const NetworkException('Something went wrong. Please try again.');
    }
  }

  dynamic _handle(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.body.isEmpty) return null;
      try {
        return jsonDecode(utf8.decode(res.bodyBytes));
      } on FormatException {
        throw const NetworkException('Received an invalid response from the server.');
      }
    }
    switch (res.statusCode) {
      case 404:
        throw NetworkException('Requested data was not found.', statusCode: res.statusCode);
      case 401:
      case 403:
        throw NetworkException('You are not authorized to view this data.',
            statusCode: res.statusCode);
      default:
        if (res.statusCode >= 500) {
          throw NetworkException('Server error (${res.statusCode}). Please try again later.',
              statusCode: res.statusCode);
        }
        throw NetworkException('Request failed (${res.statusCode}).',
            statusCode: res.statusCode);
    }
  }
}
