part of 'internet_connection_cubit.dart';

abstract class InternetConnectionState {}

class InternetConnectionInitial extends InternetConnectionState {}

class InternetConnected extends InternetConnectionState {}

class InternetDisconnected extends InternetConnectionState {}
