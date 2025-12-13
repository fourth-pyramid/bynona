import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../networking/network_info.dart';

part 'internet_connection_state.dart';

class InternetConnectionCubit extends Cubit<InternetConnectionState> {
  InternetConnectionCubit(this._networkInfo)
    : super(InternetConnectionInitial()) {
    _checkInitialConnection();
    _monitorConnection();
  }
  final NetworkInfo _networkInfo;
  StreamSubscription? _subscription;
  Timer? _debounceTimer;
  bool _isConnected = true;

  /// Synchronous getter for current connection status
  bool get isConnected => _isConnected;

  /// Check initial connectivity status on startup
  Future<void> _checkInitialConnection() async {
    final connected = await _networkInfo.isConnected;
    _isConnected = connected;
    if (connected) {
      emit(InternetConnected());
    } else {
      emit(InternetDisconnected());
    }
  }

  void _monitorConnection() {
    _subscription = _networkInfo.onConnectivityChanged.listen((results) {
      final connected = !results.contains(ConnectivityResult.none);

      // Debounce rapid connectivity changes
      _debounceTimer?.cancel();
      _debounceTimer = Timer(const Duration(milliseconds: 500), () {
        _isConnected = connected;
        if (connected) {
          emit(InternetConnected());
        } else {
          emit(InternetDisconnected());
        }
      });
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    _debounceTimer?.cancel();
    return super.close();
  }
}
