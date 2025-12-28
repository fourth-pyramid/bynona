import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/service/cache_helper.dart';
import '../../../core/service/dio_helper.dart';
import '../../../core/service/service_locator.dart';
import '../../favorites/cubit/favorite_cubit.dart';
import '../../cart/cubit/cart_cubit.dart';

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
    CacheHelper.savePriceMode(modeString);

    // Refresh Favorites and Cart data to reflect new prices
    getIt<FavoriteCubit>().getFavorites();
    getIt<CartCubit>().getCart();

    emit(PriceModeState(mode));
  }
}
