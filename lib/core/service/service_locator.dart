import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../../features/profile/cubit/contact_cubit.dart';
import '../../features/profile/repo/contact_repo.dart';

import '../../features/category_items/repo/category_items_repo.dart';
import '../../features/category_items/service/category_items_service.dart';
import '../../features/category_items/view_model/category_items_cubit.dart';
import '../../features/setting_profile/view_model/language_cubit/language_cubit.dart';
import '../../features/setting_profile/view_model/theme_cubit/theme_cubit.dart';

import '../../features/auth/repo/login_repo.dart';
import '../../features/auth/repo/otp_repo.dart';
import '../../features/auth/repo/reset_password_repo.dart';
import '../../features/auth/repo/signup_repo.dart';
import '../../features/auth/service/login_service.dart';
import '../../features/auth/service/otp_service.dart';
import '../../features/auth/service/reset_password_service.dart';
import '../../features/auth/service/signup_service.dart';
import '../../features/auth/view_model/forgot_password_cubit/forgot_password_cubit.dart';
import '../../features/auth/view_model/login_cubit/login_cubit.dart';
import '../../features/auth/view_model/otp_cubit/otp_cubit.dart';
import '../../features/auth/view_model/otp_cubit/otp_state.dart';
import '../../features/auth/view_model/reset_password_cubit/reset_password_cubit.dart';
import '../../features/auth/view_model/signup_cubit/signup_cubit.dart';
import '../../features/categories/repo/category_repo.dart';
import '../../features/categories/service/category_service.dart';

import '../../features/categories/view_model/category_cubit.dart';
import '../../features/cart/cubit/cart_cubit.dart';
import '../../features/cart/repo/cart_repo.dart';
import '../../features/home/all_products/repo/all_products_repo.dart';
import '../../features/home/all_products/service/all_products_service.dart';
import '../../features/home/all_products/view_model/all_products_cubit.dart';
import '../../features/home/offer_products/repo/offer_items_repo.dart';
import '../../features/home/offer_products/service/offer_items_service.dart';
import '../../features/home/offer_products/view_model/offer_items_cubit.dart';
import '../../features/home/recently_products/repo/recently_items_repo.dart';
import '../../features/home/recently_products/service/recently_items_service.dart';
import '../../features/home/recently_products/view_model/recently_items_cubit.dart';
import '../../features/product/repo/product_repo.dart';
import '../../features/product/service/product_service.dart';
import '../../features/product/view_model/product_cubit/product_cubit.dart';
import '../../features/search/repo/search_repo.dart';
import '../../features/search/service/search_service.dart';
import '../../features/search/view_model/search_cubit.dart';
import '../../features/product/repo/review_repo.dart';
import '../../features/product/service/review_service.dart';
import '../../features/product/view_model/reviews_cubit/review_cubit.dart';
import '../service/checkout_service.dart';
import '../../features/cart/repo/checkout_repo.dart';
import '../../features/cart/cubit/checkout_cubit.dart';

import '../../features/home/banner/repo/banner_repo.dart';
import '../../features/home/banner/service/banner_service.dart';
import '../../features/home/banner/view_model/banner_cubit.dart';

import '../../features/favorites/cubit/favorite_cubit.dart';
import '../../features/favorites/repo/favorite_repo.dart';
import '../../features/favorites/service/favorite_service.dart';
import 'auth_service.dart';
import 'cart_service.dart';
import '../../features/orders/services/orders_service.dart';
import '../../features/orders/repos/orders_repo.dart';
import '../../features/orders/view_model/orders_cubit/orders_cubit.dart';
import '../../features/orders/view_model/order_details_cubit/order_details_cubit.dart';
import '../../features/notification/service/notification_service.dart';
import '../../features/notification/repo/notification_repo.dart';
import '../../features/notification/view_model/notification_cubit.dart';
import '../../features/wholesale_or_retail/view_model/price_mode_cubit.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Setup and register all services with the service locator
Future<void> setupServiceLocator({
  ThemeMode initialThemeMode = ThemeMode.system,
}) async {
  // Register Services
  getIt
    ..registerLazySingleton<Connectivity>(() => Connectivity())
    ..registerLazySingleton<AuthService>(() => AuthService())
    ..registerLazySingleton<LoginService>(() => LoginService())
    ..registerLazySingleton<SignupService>(() => SignupService())
    ..registerLazySingleton<OtpService>(() => OtpService())
    ..registerLazySingleton<ResetPasswordService>(() => ResetPasswordService())
    ..registerLazySingleton<CategoryService>(() => CategoryService())
    ..registerLazySingleton<CategoryItemsService>(() => CategoryItemsService())
    ..registerLazySingleton<AllProductsService>(() => AllProductsService())
    ..registerLazySingleton<RecentlyItemsService>(() => RecentlyItemsService())
    ..registerLazySingleton<OfferItemsService>(() => OfferItemsService())
    ..registerLazySingleton<ProductService>(() => ProductService())
    ..registerLazySingleton<FavoriteService>(() => FavoriteService())
    ..registerLazySingleton<SearchService>(() => SearchService())
    ..registerLazySingleton<CartService>(() => CartService())
    ..registerLazySingleton<ReviewService>(() => ReviewService())
    ..registerLazySingleton<BannerService>(() => BannerService())
    ..registerLazySingleton<CheckoutService>(() => CheckoutService())
    ..registerLazySingleton<OrdersService>(() => OrdersService())
    ..registerLazySingleton<NotificationService>(() => NotificationService())
    // Register Repositories
    ..registerLazySingleton<LoginRepo>(() => LoginRepo(loginService: getIt()))
    ..registerLazySingleton<SignupRepo>(
      () => SignupRepo(signupService: getIt()),
    )
    ..registerLazySingleton<OtpRepo>(() => OtpRepo(otpService: getIt()))
    ..registerLazySingleton<ResetPasswordRepo>(
      () => ResetPasswordRepo(resetPasswordService: getIt()),
    )
    ..registerLazySingleton<CategoryRepo>(() => CategoryRepo(service: getIt()))
    ..registerLazySingleton<CategoryItemsRepo>(
      () => CategoryItemsRepo(service: getIt()),
    )
    ..registerLazySingleton<AllProductsRepo>(
      () => AllProductsRepo(service: getIt()),
    )
    ..registerLazySingleton<RecentlyItemsRepo>(
      () => RecentlyItemsRepo(service: getIt()),
    )
    ..registerLazySingleton<OfferItemsRepo>(
      () => OfferItemsRepo(service: getIt()),
    )
    ..registerLazySingleton<ProductRepo>(() => ProductRepo(service: getIt()))
    ..registerLazySingleton<FavoriteRepo>(() => FavoriteRepo(service: getIt()))
    ..registerLazySingleton<SearchRepo>(() => SearchRepo(getIt()))
    ..registerLazySingleton<CartRepo>(() => CartRepo(service: getIt()))
    ..registerLazySingleton<ReviewRepo>(() => ReviewRepo(getIt()))
    ..registerLazySingleton<BannerRepo>(() => BannerRepo(getIt()))
    ..registerLazySingleton<CheckoutRepo>(() => CheckoutRepo(service: getIt()))
    ..registerLazySingleton<OrdersRepo>(() => OrdersRepo(getIt()))
    ..registerLazySingleton<NotificationRepo>(() => NotificationRepo(getIt()))
    // Register Cubits
    ..registerSingleton<ThemeCubit>(ThemeCubit(initialThemeMode))
    ..registerSingleton<PriceModeCubit>(PriceModeCubit())
    ..registerLazySingleton<LanguageCubit>(() => LanguageCubit())
    ..registerFactory<LoginCubit>(() => LoginCubit(loginRepo: getIt()))
    ..registerFactory<SignupCubit>(() => SignupCubit(repository: getIt()))
    ..registerFactoryParam<OtpCubit, OtpFlowType, void>(
      (flowType, _) => OtpCubit(otpRepo: getIt(), flowType: flowType),
    )
    ..registerFactory<ForgotPasswordCubit>(
      () => ForgotPasswordCubit(otpRepo: getIt()),
    )
    ..registerFactory<ResetPasswordCubit>(
      () => ResetPasswordCubit(resetPasswordRepo: getIt()),
    )
    ..registerFactory<CategoryCubit>(() => CategoryCubit(repository: getIt()))
    // Important: Register with params. categoryId is optional.
    ..registerFactoryParam<CategoryItemsCubit, ItemFetchType, int?>(
      (fetchType, categoryId) => CategoryItemsCubit(
        repository: getIt(),
        fetchType: fetchType,
        categoryId: categoryId,
      ),
    )
    ..registerFactory<AllProductsCubit>(
      () => AllProductsCubit(repository: getIt()),
    )
    ..registerFactory<RecentlyItemsCubit>(
      () => RecentlyItemsCubit(repository: getIt()),
    )
    ..registerFactory<OfferItemsCubit>(
      () => OfferItemsCubit(repository: getIt()),
    )
    ..registerFactory<ProductCubit>(() => ProductCubit(repository: getIt()))
    ..registerFactory<SearchCubit>(() => SearchCubit(getIt()))
    ..registerLazySingleton<FavoriteCubit>(() => FavoriteCubit(getIt()))
    ..registerLazySingleton<CartCubit>(() => CartCubit(getIt()))
    ..registerFactory<ReviewCubit>(() => ReviewCubit(getIt()))
    ..registerFactory<BannerCubit>(() => BannerCubit(getIt()))
    ..registerFactory<CheckoutCubit>(() => CheckoutCubit(getIt()))
    ..registerFactory<OrdersCubit>(() => OrdersCubit(getIt()))
    ..registerFactory<OrderDetailsCubit>(() => OrderDetailsCubit(getIt()))
    ..registerFactory<NotificationCubit>(() => NotificationCubit(getIt()))
    // Contact Us
    ..registerLazySingleton<ContactRepo>(() => ContactRepo())
    ..registerFactory<ContactCubit>(() => ContactCubit(getIt()));
}
