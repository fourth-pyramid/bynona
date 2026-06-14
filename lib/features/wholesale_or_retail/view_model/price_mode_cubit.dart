import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/service/cache_helper.dart';
import 'package:bynona/core/service/dio_helper.dart';
import 'package:bynona/features/cart/viewmodels/cart_cubit.dart';
import 'package:bynona/features/favorites/viewmodels/favorite_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PriceMode { wholesale, retail }

class PriceModeState {
  PriceModeState(this.mode);
  final PriceMode mode;
}

class PriceModeCubit extends Cubit<PriceModeState> {
  PriceModeCubit() : super(PriceModeState(_getInitialMode()));

  static PriceMode _getInitialMode() {
    final modeString = CacheHelper.getPriceMode();
    if (modeString == 'retail') {
      return PriceMode.retail;
    }
    return PriceMode.wholesale; // Default
  }

  void setPriceMode(PriceMode mode) {
    final modeString = mode == PriceMode.wholesale ? 'wholesale' : 'retail';
    DioHelper.setPriceMode(modeString);
    unawaited(CacheHelper.savePriceMode(modeString));

    // Refresh Favorites and Cart data to reflect new prices
    unawaited(getIt<FavoriteCubit>().getFavorites());
    unawaited(getIt<CartCubit>().getCart());

    emit(PriceModeState(mode));
  }
}
