import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'network_info.dart';

/// Mixin for Cubits that need to monitor connectivity and auto-refresh on reconnection.
///
/// This mixin provides:
/// - Automatic connectivity monitoring
/// - Auto-refresh when internet connection is restored
/// - Proper cleanup of subscriptions
///
/// Usage:
/// ```dart
/// class MyCubit extends Cubit<MyState> with ConnectivityMixin<MyState> {
///   MyCubit({required this.networkInfo}) : super(MyInitialState()) {
///     initConnectivityMonitoring();
///   }
///
///   final NetworkInfo networkInfo;
///
///   @override
///   void refreshData() {
///     // Implement your data refresh logic here
///     fetchMyData();
///   }
/// }
/// ```
mixin ConnectivityMixin<T> on Cubit<T> {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  bool _wasDisconnected = false;

  /// NetworkInfo instance - must be provided by the implementing Cubit
  NetworkInfo get networkInfo;

  /// Refresh data method - must be implemented by the implementing Cubit
  ///
  /// This method will be called automatically when internet connection is restored
  /// after being disconnected.
  void refreshData();

  /// Initialize connectivity monitoring.
  ///
  /// Call this method in your Cubit's constructor after super().
  void initConnectivityMonitoring() {
    _monitorConnectivity();
  }

  /// Monitor connectivity changes and trigger auto-refresh on reconnection
  void _monitorConnectivity() {
    _connectivitySubscription = networkInfo.onConnectivityChanged.listen((
      results,
    ) {
      final isConnected = !results.contains(ConnectivityResult.none);

      // Auto-refresh when reconnected (was offline, now online)
      if (_wasDisconnected && isConnected && !isClosed) {
        debugPrint('$runtimeType: Reconnected - auto-refreshing data');
        refreshData();
      }

      _wasDisconnected = !isConnected;
    });
  }

  /// Cleanup connectivity subscription
  ///
  /// This is called automatically when the Cubit is closed.
  /// Override close() in your Cubit and call disposeConnectivityMonitoring().
  void disposeConnectivityMonitoring() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }
}
