import 'dart:io';

/// Checks real connectivity with a DNS lookup, so turning off Wi-Fi
/// shows the error state even though the mock API never hits the network.
class ConnectivityProbe {
  const ConnectivityProbe({
    this.host = 'example.com',
    this.timeout = const Duration(seconds: 3),
  });

  final String host;
  final Duration timeout;

  Future<bool> isOnline() async {
    try {
      final result = await InternetAddress.lookup(host).timeout(timeout);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on Exception {
      // SocketException when offline, TimeoutException on a dead network.
      return false;
    }
  }
}
