import 'package:get_it/get_it.dart';
import 'auth_service.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Setup and register all services with the service locator
Future<void> setupServiceLocator() async {
  // Register AuthService as a lazy singleton
  // It will be created only when first accessed
  getIt.registerLazySingleton<AuthService>(() => AuthService());
}
