import 'package:bynona/features/home/models/banner_model.dart';
import 'package:bynona/features/product/model/product.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum RequestStatus { initial, loading, success, failure }

@immutable
class HomeState extends Equatable {
  const HomeState({
    this.bannerStatus = RequestStatus.initial,
    this.banners = const [],
    this.offersStatus = RequestStatus.initial,
    this.offerProducts = const [],
    this.recentlyStatus = RequestStatus.initial,
    this.recentlyProducts = const [],
    this.allProductsStatus = RequestStatus.initial,
    this.allProductsPaginationStatus = RequestStatus.initial,
    this.allProducts = const [],
    this.currentPage = 1,
    this.lastPage = 1,
    this.hasReachedMax = false,
    this.errorMessage,
  });

  final RequestStatus bannerStatus;
  final List<BannerModel> banners;

  final RequestStatus offersStatus;
  final List<Product> offerProducts;

  final RequestStatus recentlyStatus;
  final List<Product> recentlyProducts;

  final RequestStatus allProductsStatus;
  final RequestStatus allProductsPaginationStatus;
  final List<Product> allProducts;
  final int currentPage;
  final int lastPage;
  final bool hasReachedMax;

  final String? errorMessage;

  HomeState copyWith({
    RequestStatus? bannerStatus,
    List<BannerModel>? banners,
    RequestStatus? offersStatus,
    List<Product>? offerProducts,
    RequestStatus? recentlyStatus,
    List<Product>? recentlyProducts,
    RequestStatus? allProductsStatus,
    RequestStatus? allProductsPaginationStatus,
    List<Product>? allProducts,
    int? currentPage,
    int? lastPage,
    bool? hasReachedMax,
    String? errorMessage,
  }) => HomeState(
    bannerStatus: bannerStatus ?? this.bannerStatus,
    banners: banners ?? this.banners,
    offersStatus: offersStatus ?? this.offersStatus,
    offerProducts: offerProducts ?? this.offerProducts,
    recentlyStatus: recentlyStatus ?? this.recentlyStatus,
    recentlyProducts: recentlyProducts ?? this.recentlyProducts,
    allProductsStatus: allProductsStatus ?? this.allProductsStatus,
    allProductsPaginationStatus:
        allProductsPaginationStatus ?? this.allProductsPaginationStatus,
    allProducts: allProducts ?? this.allProducts,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  @override
  List<Object?> get props => [
    bannerStatus,
    banners,
    offersStatus,
    offerProducts,
    recentlyStatus,
    recentlyProducts,
    allProductsStatus,
    allProductsPaginationStatus,
    allProducts,
    currentPage,
    lastPage,
    hasReachedMax,
    errorMessage,
  ];
}
