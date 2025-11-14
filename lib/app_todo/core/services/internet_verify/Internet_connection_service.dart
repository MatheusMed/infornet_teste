import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class InternetConnectionService {
  static final InternetConnectionService _i =
      InternetConnectionService._internal();

  factory InternetConnectionService() => _i;

  InternetConnectionService._internal();

  final Connectivity _connectivity = Connectivity();

  Future<bool> hasInternet() async {
    final result = await _connectivity.checkConnectivity();
    if (result == ConnectivityResult.none) {
      return false;
    }

    try {
      final response = await InternetAddress.lookup('google.com');
      if (response.isNotEmpty && response.first.rawAddress.isNotEmpty) {
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  Stream<List<ConnectivityResult>> listenConnection() {
    return _connectivity.onConnectivityChanged;
  }

  Stream<bool> listenInternetStatus() async* {
    await for (final result in _connectivity.onConnectivityChanged) {
      if (result == ConnectivityResult.none) {
        yield false;
      } else {
        // Verifica internet real
        yield await hasInternet();
      }
    }
  }
}
