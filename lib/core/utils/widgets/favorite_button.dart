import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/product/model/product.dart';
import '../responsive_helper.dart';
import '../../../features/favorites/cubit/favorite_cubit.dart';
import '../../service/service_locator.dart';
import '../../service/auth_service.dart';
import '../show_login_dialog.dart';
import '../../../l10n/app_localizations.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({
    required this.productId,
    required this.product,
    this.size,
    this.activeColor,
    this.inactiveColor,
    super.key,
  });

  final int productId;
  final Product product;
  final double? size;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late final ValueNotifier<bool> _isFavoriteNotifier;

  @override
  void initState() {
    super.initState();
    _isFavoriteNotifier = ValueNotifier<bool>(
      getIt<FavoriteCubit>().isFavorite(widget.productId),
    );
  }

  @override
  void dispose() {
    _isFavoriteNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocListener<FavoriteCubit, FavoriteState>(
      bloc: getIt<FavoriteCubit>(),
      listener: (context, state) {
        if (state is FavoriteLoaded || state is FavoriteSuccess) {
          final isFav = getIt<FavoriteCubit>().isFavorite(widget.productId);
          if (_isFavoriteNotifier.value != isFav) {
            _isFavoriteNotifier.value = isFav;
          }
        }
      },
      child: ValueListenableBuilder<bool>(
        valueListenable: _isFavoriteNotifier,
        builder: (context, isFavorite, child) {
          final theme = Theme.of(context);
          return GestureDetector(
            onTap: () {
              if (getIt<AuthService>().isLoggedIn) {
                _isFavoriteNotifier.value = !isFavorite;
                getIt<FavoriteCubit>().addFavorite(
                  productId: widget.productId,
                  product: widget.product,
                );

                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isFavoriteNotifier.value
                          ? localizations.product_added_to_favorites_text
                          : localizations.product_removed_from_favorites_text,
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );
              } else {
                showLoginDialog(context);
              }
            },
            child: Container(
              padding: EdgeInsets.all(3.5.toW),
              decoration: BoxDecoration(
                color: isFavorite
                    ? (widget.activeColor ?? theme.primaryColor).withAlpha(
                        (0.12 * 255).toInt(),
                      )
                    : theme.colorScheme.surfaceContainerHighest.withAlpha(
                        (0.4 * 255).toInt(),
                      ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                size: widget.size ?? 20.toW,
                color: isFavorite
                    ? (widget.activeColor ?? theme.primaryColor)
                    : widget.inactiveColor ?? theme.iconTheme.color,
              ),
            ),
          );
        },
      ),
    );
  }
}
