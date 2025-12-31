import 'package:flutter/material.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:phone_text_field/phone_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/dio_helper.dart';
import '../../../core/service/service_locator.dart';
import '../../../core/utils/address_formatter.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/custom_snack_bar.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../core/utils/widgets/divider.dart';
import '../../../core/utils/governorates_data.dart';
import '../../../l10n/app_localizations.dart';
import '../../setting_profile/widget/change_adress.dart';
import '../../setting_profile/model/address_model.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/cart_cubit.dart';

class CashOnDelevry extends StatefulWidget {
  const CashOnDelevry({required this.totalPrice, super.key});
  final String totalPrice;

  @override
  State<CashOnDelevry> createState() => _CashOnDelevryState();
}

class _CashOnDelevryState extends State<CashOnDelevry> {
  late Future<List<Address>> addressesFuture;

  final ValueNotifier<Address?> _selectedAddressNotifier =
      ValueNotifier<Address?>(null);
  final ValueNotifier<bool> _isTemporaryAddressNotifier = ValueNotifier<bool>(
    false,
  );
  final ValueNotifier<String?> _selectedGovernorateNotifier =
      ValueNotifier<String?>(null);
  final ValueNotifier<String> _shippingFeeNotifier = ValueNotifier<String>('0');
  final ValueNotifier<bool> _isLoadingShippingNotifier = ValueNotifier<bool>(
    true,
  );

  final TextEditingController _tempCityController = TextEditingController();
  final TextEditingController _tempStreetController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  String _phoneNumber = '';

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    addressesFuture = fetchAddresses();
  }

  @override
  void dispose() {
    _tempCityController.dispose();
    _tempStreetController.dispose();
    _fullNameController.dispose();
    _selectedAddressNotifier.dispose();
    _isTemporaryAddressNotifier.dispose();
    _selectedGovernorateNotifier.dispose();
    _shippingFeeNotifier.dispose();
    _isLoadingShippingNotifier.dispose();
    super.dispose();
  }

  Future<List<Address>> fetchAddresses() async {
    try {
      final response = await DioHelper.getData(url: 'address');
      final data = response.data as Map<String, dynamic>;
      final innerData = data['data'] as Map<String, dynamic>;
      final List listData = innerData['data'] as List;
      final addresses = listData
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList();

      return addresses;
    } catch (e) {
      return [];
    }
  }

  /// ===================== Validators =====================
  String? validateName(String? value) {
    final localizations = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) {
      return localizations.enter_full_name_validation_text;
    }
    if (value.trim().length < 3) {
      return localizations.name_too_short_text;
    }
    return null;
  }

  String? validatePhone(String phone) {
    final localizations = AppLocalizations.of(context)!;
    if (phone.isEmpty) return localizations.enter_phone_validation_text;
    final regex = RegExp(r'^\+\d{8,15}$'); // E.164 format
    if (!regex.hasMatch(phone)) return localizations.invalid_phone_text;
    return null;
  }

  String? validateAddress(String? value) {
    final localizations = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) {
      return localizations.select_or_enter_address_text;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => getIt<CheckoutCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(localizations.cash_on_delivery_text)),
        body: InternetStateManager(
          onRestoreInternetConnection: () {
            addressesFuture = fetchAddresses();
            _isLoadingShippingNotifier.value = true;
          },
          child: Builder(
            builder: (context) => SafeArea(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 10.toW,
                    vertical: 18.toH,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ================= ADDRESS =================
                      Text(
                        localizations.address_text,
                        style: theme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 8.toH),

                      FutureBuilder<List<Address>>(
                        future: addressesFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CustomLoadingIndicator(),
                            );
                          }

                          final addresses = snapshot.data ?? [];

                          // Pre-select first valid address and fetch shipping
                          if (_selectedAddressNotifier.value == null &&
                              !_isTemporaryAddressNotifier.value) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted) {
                                if (addresses.isNotEmpty) {
                                  _selectedAddressNotifier.value =
                                      addresses.first;
                                  final selectedAddress =
                                      _selectedAddressNotifier.value!;
                                  String? govName = selectedAddress.governorate;
                                  if (govName == null &&
                                      selectedAddress.address.contains(' - ')) {
                                    final parts = selectedAddress.address.split(
                                      ' - ',
                                    );
                                    if (getGovernorateIdByName(parts[0]) !=
                                        null) {
                                      govName = parts[0];
                                    }
                                  }
                                  final govId = govName != null
                                      ? getGovernorateIdByName(govName)
                                      : null;
                                  context.read<CheckoutCubit>().getShippingFee(
                                    governorateId: govId,
                                  );
                                } else {
                                  // No addresses, fetch default shipping (0)
                                  context
                                      .read<CheckoutCubit>()
                                      .getShippingFee();
                                }
                              }
                            });
                          }

                          return ValueListenableBuilder<bool>(
                            valueListenable: _isTemporaryAddressNotifier,
                            builder: (context, isTemporaryAddress, _) {
                              return ValueListenableBuilder<Address?>(
                                valueListenable: _selectedAddressNotifier,
                                builder: (context, selectedAddress, _) {
                                  return Column(
                                    children: [
                                      RadioGroup<Address>(
                                        groupValue: isTemporaryAddress
                                            ? null
                                            : selectedAddress,
                                        onChanged: (value) {
                                          _selectedAddressNotifier.value =
                                              value;
                                          _isTemporaryAddressNotifier.value =
                                              false;

                                          if (value != null) {
                                            String? govName = value.governorate;
                                            if (govName == null &&
                                                value.address.contains(' - ')) {
                                              final parts = value.address.split(
                                                ' - ',
                                              );
                                              if (getGovernorateIdByName(
                                                    parts[0],
                                                  ) !=
                                                  null) {
                                                govName = parts[0];
                                              }
                                            }
                                            final govId = govName != null
                                                ? getGovernorateIdByName(
                                                    govName,
                                                  )
                                                : null;
                                            context
                                                .read<CheckoutCubit>()
                                                .getShippingFee(
                                                  governorateId: govId,
                                                );
                                          }
                                        },
                                        child: Column(
                                          children: addresses
                                              .map(
                                                (address) =>
                                                    RadioListTile<Address>(
                                                      contentPadding:
                                                          EdgeInsets.zero,
                                                      title: Text(
                                                        address.nameAddress,
                                                      ),
                                                      subtitle: Text(
                                                        address.address,
                                                      ),
                                                      value: address,
                                                    ),
                                              )
                                              .toList(),
                                        ),
                                      ),

                                      RadioGroup<bool>(
                                        groupValue: isTemporaryAddress,
                                        onChanged: (value) {
                                          _isTemporaryAddressNotifier.value =
                                              value ?? false;
                                          _selectedAddressNotifier.value = null;

                                          // Reset shipping or keep previous?
                                          // If temporary, user hasn't selected governorate yet, so maybe reset to default?
                                          if (_isTemporaryAddressNotifier
                                                  .value &&
                                              _selectedGovernorateNotifier
                                                      .value !=
                                                  null) {
                                            final govId =
                                                getGovernorateIdByName(
                                                  _selectedGovernorateNotifier
                                                      .value!,
                                                );
                                            context
                                                .read<CheckoutCubit>()
                                                .getShippingFee(
                                                  governorateId: govId,
                                                );
                                          } else {
                                            context
                                                .read<CheckoutCubit>()
                                                .getShippingFee();
                                          }
                                        },
                                        child: RadioListTile<bool>(
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            localizations
                                                .temporary_address_text,
                                          ),
                                          value: true,
                                        ),
                                      ),

                                      if (isTemporaryAddress)
                                        Padding(
                                          padding: EdgeInsets.only(top: 8.toH),
                                          child: ValueListenableBuilder<String?>(
                                            valueListenable:
                                                _selectedGovernorateNotifier,
                                            builder: (context, selectedGovernorate, _) {
                                              return Column(
                                                children: [
                                                  DropdownButtonFormField<
                                                    String
                                                  >(
                                                    value: selectedGovernorate,
                                                    hint: const Text(
                                                      'اختر المحافظة',
                                                    ),
                                                    decoration: InputDecoration(
                                                      contentPadding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 16.toW,
                                                            vertical: 12.toH,
                                                          ),
                                                      border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8.0,
                                                            ),
                                                      ),
                                                    ),
                                                    items: egyptGovernorates
                                                        .map(
                                                          (String value) =>
                                                              DropdownMenuItem<
                                                                String
                                                              >(
                                                                value: value,
                                                                child: Text(
                                                                  value,
                                                                ),
                                                              ),
                                                        )
                                                        .toList(),
                                                    onChanged: (val) {
                                                      _selectedGovernorateNotifier
                                                              .value =
                                                          val;
                                                      if (val != null) {
                                                        final govId =
                                                            getGovernorateIdByName(
                                                              val,
                                                            );
                                                        context
                                                            .read<
                                                              CheckoutCubit
                                                            >()
                                                            .getShippingFee(
                                                              governorateId:
                                                                  govId,
                                                            );
                                                      }
                                                    },
                                                    validator: (value) =>
                                                        isTemporaryAddress &&
                                                            (value == null ||
                                                                value.isEmpty)
                                                        ? localizations
                                                              .required_text
                                                        : null,
                                                  ),
                                                  SizedBox(height: 12.toH),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: CustomFormField(
                                                          controller:
                                                              _tempCityController,
                                                          hint: 'المدينه',
                                                          theme: theme,
                                                          inputFormatters: [
                                                            AddressFormatter(),
                                                          ],
                                                          validator:
                                                              validateAddress,
                                                        ),
                                                      ),
                                                      SizedBox(width: 6.toW),
                                                      Expanded(
                                                        child: CustomFormField(
                                                          controller:
                                                              _tempStreetController,
                                                          hint: 'الشارع',
                                                          theme: theme,
                                                          inputFormatters: [
                                                            AddressFormatter(),
                                                          ],
                                                          validator:
                                                              validateAddress,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),

                      SizedBox(height: 12.toH),

                      /// ================= NAME =================
                      CustomFormField(
                        controller: _fullNameController,
                        hint: localizations.enter_full_name_text,
                        theme: theme,
                        validator: validateName,
                      ),

                      SizedBox(height: 12.toH),

                      /// ================= PHONE =================
                      PhoneTextField(
                        invalidNumberMessage:
                            localizations.phone_number_validation_error,
                        dialogTitle: '',
                        initialCountryCode: 'EG',
                        searchTextStyle: theme.textTheme.titleMedium,
                        decoration: InputDecoration(
                          labelText: localizations.phone_number_text,
                          border: theme.inputDecorationTheme.border,
                        ),
                        searchFieldInputDecoration: InputDecoration(
                          hintText: localizations.search_country_text,
                          border: theme.inputDecorationTheme.border,
                          suffixIcon: const Icon(Icons.search),
                        ),
                        onChanged: (phoneNumber) {
                          final countryCode = phoneNumber.countryCode;
                          var localNumber = phoneNumber.number;
                          if (localNumber.startsWith('0')) {
                            localNumber = localNumber.substring(1);
                          }
                          _phoneNumber = '$countryCode$localNumber';
                        },
                      ),

                      SizedBox(height: 16.toH),

                      /// ================= PRICES =================
                      Text(
                        localizations.prices_text,
                        style: theme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 12.toH),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            localizations.price_before_shipping_text,
                            style: theme.textTheme.bodyMedium,
                          ),
                          Text(
                            '${widget.totalPrice} ${localizations.egp_text}',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),

                      SizedBox(height: 6.toH),
                      BlocConsumer<CheckoutCubit, CheckoutState>(
                        listener: (context, state) {
                          if (state is ShippingFeeSuccess) {
                            _shippingFeeNotifier.value = state.shippingFee;
                            _isLoadingShippingNotifier.value = false;
                          } else if (state is ShippingFeeError) {
                            _isLoadingShippingNotifier.value = false;
                          }
                        },
                        builder: (context, state) {
                          return ValueListenableBuilder<bool>(
                            valueListenable: _isLoadingShippingNotifier,
                            builder: (context, isLoadingShipping, _) {
                              return ValueListenableBuilder<String>(
                                valueListenable: _shippingFeeNotifier,
                                builder: (context, shippingFee, _) {
                                  final double subtotal =
                                      double.tryParse(widget.totalPrice) ?? 0;
                                  final double shipping =
                                      double.tryParse(shippingFee) ?? 0;
                                  final double total = subtotal + shipping;

                                  return Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            localizations.shipping_fee_text,
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                          isLoadingShipping
                                              ? const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                      ),
                                                )
                                              : Text(
                                                  '$shippingFee ${localizations.egp_text}',
                                                  style: theme
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                        ],
                                      ),
                                      const CustomDivier(),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            localizations.total_price_text,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                          Text(
                                            '$total ${localizations.egp_text}',
                                            style: theme.textTheme.titleMedium,
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        /// ================= SAVE BUTTON =================
        bottomNavigationBar: BlocConsumer<CheckoutCubit, CheckoutState>(
          listener: (context, state) {
            if (state is CheckoutSuccess) {
              getIt<CartCubit>().getCart();
              CustomSnackBar.show(
                context,
                localizations.order_confirmed_successfully_text,
              );
              Navigator.pop(context);
            } else if (state is CheckoutError) {
              CustomSnackBar.show(context, state.message);
            }
          },
          builder: (context, state) => SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.toW,
                end: 16.toW,
                bottom: 6.toH,
              ),
              child: CustomButton(
                text: state is CheckoutLoading
                    ? const CustomLoadingIndicator()
                    : Text(localizations.confirm_order_button_text),
                onPressed: state is CheckoutLoading
                    ? null
                    : () {
                        if (!_formKey.currentState!.validate()) return;

                        String address = '';
                        int? govId;

                        if (_isTemporaryAddressNotifier.value) {
                          address =
                              '${_selectedGovernorateNotifier.value} - ${_tempCityController.text} - ${_tempStreetController.text}';
                          if (_selectedGovernorateNotifier.value != null) {
                            govId = getGovernorateIdByName(
                              _selectedGovernorateNotifier.value!,
                            );
                          }
                        } else if (_selectedAddressNotifier.value != null) {
                          final selectedAddress =
                              _selectedAddressNotifier.value!;
                          address = selectedAddress.address;
                          String? govName = selectedAddress.governorate;
                          if (govName == null && address.contains(' - ')) {
                            final parts = address.split(' - ');
                            if (getGovernorateIdByName(parts[0]) != null) {
                              govName = parts[0];
                            }
                          }
                          if (govName != null) {
                            govId = getGovernorateIdByName(govName);
                          }
                        }

                        context.read<CheckoutCubit>().checkout(
                          userAddress: address,
                          userName: _fullNameController.text,
                          userPhone: _phoneNumber,
                          governorateId: govId,
                        );
                      },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
