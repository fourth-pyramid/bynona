import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../../../core/di/locator.dart';
import '../../../../core/enums/request_status.dart';
import '../../../../core/service/auth_service.dart';
import '../../../../core/service/dio_helper.dart';
import '../../../../core/utils/address_formatter.dart';
import '../../../../core/utils/custom_snack_bar.dart';
import '../../../../core/utils/governorates_data.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_form_field.dart';
import '../../../../core/widgets/custom_loading_indicator.dart';
import '../../../../core/widgets/divider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../setting_profile/model/address_model.dart';
import '../../../setting_profile/widget/change_adress.dart';
import '../../viewmodels/cart_cubit.dart';
import '../../viewmodels/checkout_cubit.dart';

/// Consolidated state for checkout form to reduce rebuilds
class _CheckoutFormState {
  const _CheckoutFormState({
    this.selectedAddress,
    this.isTemporaryAddress = false,
    this.selectedGovernorate,
    this.shippingFee = '0',
    this.isLoadingShipping = true,
  });
  final Address? selectedAddress;
  final bool isTemporaryAddress;
  final String? selectedGovernorate;
  final String shippingFee;
  final bool isLoadingShipping;

  _CheckoutFormState copyWith({
    Address? selectedAddress,
    bool? isTemporaryAddress,
    String? selectedGovernorate,
    String? shippingFee,
    bool? isLoadingShipping,
    bool clearSelectedAddress = false,
    bool clearGovernorate = false,
  }) => _CheckoutFormState(
    selectedAddress: clearSelectedAddress
        ? null
        : (selectedAddress ?? this.selectedAddress),
    isTemporaryAddress: isTemporaryAddress ?? this.isTemporaryAddress,
    selectedGovernorate: clearGovernorate
        ? null
        : (selectedGovernorate ?? this.selectedGovernorate),
    shippingFee: shippingFee ?? this.shippingFee,
    isLoadingShipping: isLoadingShipping ?? this.isLoadingShipping,
  );
}

class CashOnDelivery extends StatelessWidget {
  const CashOnDelivery({required this.totalPrice, super.key});
  final String totalPrice;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => getIt<CheckoutCubit>(),
    child: _CashOnDeliveryContent(totalPrice: totalPrice),
  );
}

class _CashOnDeliveryContent extends StatefulWidget {
  const _CashOnDeliveryContent({required this.totalPrice});
  final String totalPrice;

  @override
  State<_CashOnDeliveryContent> createState() => _CashOnDeliveryContentState();
}

class _CashOnDeliveryContentState extends State<_CashOnDeliveryContent> {
  // Single ValueNotifier for all form state to prevent rebuild cascades
  final ValueNotifier<_CheckoutFormState> _formStateNotifier = ValueNotifier(
    const _CheckoutFormState(),
  );

  final TextEditingController _tempCityController = TextEditingController();
  final TextEditingController _tempStreetController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // Cancel token for API requests
  bool _isDisposed = false;

  late Future<List<Address>> _addressesFuture;

  @override
  void initState() {
    super.initState();
    _initializeUserData();
    _addressesFuture = _fetchAddresses();
  }

  void _initializeUserData() {
    final user = getIt<AuthService>().user;
    if (user == null) return;

    _fullNameController.text = '${user.firstName} ${user.lastName}'.trim();
    _phoneController.text = user.phone;
  }

  Future<List<Address>> _fetchAddresses() async {
    try {
      final response = await DioHelper.getData(url: 'address');
      final data = response.data as Map<String, dynamic>;
      final innerData = data['data'] as Map<String, dynamic>;
      final List listData = innerData['data'] as List;
      final addresses = listData
          .map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList();

      if (_isDisposed) return [];

      if (addresses.isNotEmpty) {
        final firstAddress = addresses.first;
        if (mounted) _selectAddress(firstAddress);
      } else {
        // No addresses, fetch default shipping
        if (mounted) {
          context.read<CheckoutCubit>().getShippingFee();
        }
      }
      return addresses;
    } catch (e) {
      if (_isDisposed) return [];
      // Show error to user instead of silent failure
      if (mounted) {
        CustomSnackBar.show(context, 'Failed to load addresses');
        // Still fetch default shipping
        context.read<CheckoutCubit>().getShippingFee();
      }
      return [];
    }
  }

  void _selectAddress(Address address) {
    String? govName = address.governorate;

    // Extract governorate from address format "Governorate - City - Street"
    if (govName == null && address.address.contains(' - ')) {
      final parts = address.address.split(' - ');
      if (getGovernorateIdByName(parts[0]) != null) {
        govName = parts[0];
      }
    }

    final govId = govName != null ? getGovernorateIdByName(govName) : null;

    _formStateNotifier.value = _formStateNotifier.value.copyWith(
      selectedAddress: address,
      isTemporaryAddress: false,
      clearGovernorate: true,
    );

    context.read<CheckoutCubit>().getShippingFee(governorateId: govId);
  }

  void _selectTemporaryAddress(bool isTemporary) {
    if (!isTemporary) return;

    _formStateNotifier.value = _formStateNotifier.value.copyWith(
      isTemporaryAddress: true,
      clearSelectedAddress: true,
    );

    // Check if we have a governorate selected for temporary address
    final currentGov = _formStateNotifier.value.selectedGovernorate;
    if (currentGov != null) {
      final govId = getGovernorateIdByName(currentGov);
      context.read<CheckoutCubit>().getShippingFee(governorateId: govId);
    } else {
      context.read<CheckoutCubit>().getShippingFee();
    }
  }

  void _onGovernorateChanged(String? governorate) {
    if (governorate == null) return;

    _formStateNotifier.value = _formStateNotifier.value.copyWith(
      selectedGovernorate: governorate,
    );

    final govId = getGovernorateIdByName(governorate);
    context.read<CheckoutCubit>().getShippingFee(governorateId: govId);
  }

  /// ===================== Validators =====================
  String? _validateName(String? value) {
    final localizations = AppLocalizations.of(context)!;
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return localizations.enter_full_name_validation_text;
    }
    if (trimmed.length < 3) {
      return localizations.name_too_short_text;
    }
    return null;
  }

  String? _validatePhone(String? phone) {
    if (phone == null || phone.isEmpty) {
      final localizations = AppLocalizations.of(context)!;
      return localizations.enter_phone_validation_text;
    }
    if (phone.length != 11 || !phone.startsWith('01')) {
      final localizations = AppLocalizations.of(context)!;
      return localizations.invalid_phone_text;
    }
    return null;
  }

  String? _validateAddress(String? value) {
    final localizations = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) {
      return localizations.select_or_enter_address_text;
    }
    return null;
  }

  Future<void> _submitOrder() async {
    if (!_formKey.currentState!.validate()) return;

    final formState = _formStateNotifier.value;
    final localizations = AppLocalizations.of(context)!;

    // Validate phone
    final phoneError = _validatePhone(_phoneController.text);
    if (phoneError != null) {
      CustomSnackBar.show(context, phoneError);
      return;
    }

    String address = '';
    int? govId;

    if (formState.isTemporaryAddress) {
      final governorate = formState.selectedGovernorate;
      final city = _tempCityController.text.trim();
      final street = _tempStreetController.text.trim();

      if (governorate == null) {
        CustomSnackBar.show(context, 'Please select a governorate');
        return;
      }

      address = '$governorate - $city - $street';
      govId = getGovernorateIdByName(governorate);
    } else if (formState.selectedAddress != null) {
      final selectedAddress = formState.selectedAddress!;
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
    } else {
      CustomSnackBar.show(context, localizations.select_or_enter_address_text);
      return;
    }

    // Sanitize phone number
    String rawPhone = _phoneController.text.trim().replaceAll(' ', '');
    if (rawPhone.startsWith('0')) {
      rawPhone = rawPhone.substring(1);
    }
    final String finalPhone = '+20$rawPhone';

    context.read<CheckoutCubit>().checkout(
      userAddress: address,
      userName: _fullNameController.text.trim(),
      userPhone: finalPhone,
      governorateId: govId,
    );
  }

  @override
  void dispose() {
    _isDisposed = true;
    _tempCityController.dispose();
    _tempStreetController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _formStateNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(localizations.cash_on_delivery_text)),
      body: InternetStateManager(
        onRestoreInternetConnection: () {
          setState(() {
            _addressesFuture = _fetchAddresses();
          });
          _formStateNotifier.value = _formStateNotifier.value.copyWith(
            isLoadingShipping: true,
          );
        },
        child: SafeArea(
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
                  _buildAddressSection(context, localizations, theme),
                  SizedBox(height: 12.toH),
                  _buildNameField(localizations, theme),
                  SizedBox(height: 12.toH),
                  _buildPhoneField(localizations, theme),
                  SizedBox(height: 16.toH),
                  _buildPriceSection(context, localizations, theme),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubmitButton(context, localizations),
    );
  }

  Widget _buildAddressSection(
    BuildContext context,
    AppLocalizations localizations,
    ThemeData theme,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(localizations.address_text, style: theme.textTheme.titleMedium),
      SizedBox(height: 8.toH),

      // FutureBuilder for initial load only
      FutureBuilder<List<Address>>(
        future: _addressesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CustomLoadingIndicator());
          }

          final addresses = snapshot.data ?? [];

          return ValueListenableBuilder<_CheckoutFormState>(
            valueListenable: _formStateNotifier,
            builder: (context, formState, _) => RadioGroup<Object?>(
              groupValue: formState.isTemporaryAddress
                  ? true
                  : formState.selectedAddress,
              onChanged: (value) {
                if (value is Address) {
                  _selectAddress(value);
                } else if (value == true) {
                  _selectTemporaryAddress(true);
                }
              },
              child: Column(
                children: [
                  // Saved addresses
                  ...addresses.map(
                    (address) => _AddressRadioTile(
                      address: address,
                      isSelected:
                          !formState.isTemporaryAddress &&
                          formState.selectedAddress == address,
                      onTap: () => _selectAddress(address),
                    ),
                  ),

                  // Temporary address option
                  _TemporaryAddressRadioTile(
                    isSelected: formState.isTemporaryAddress,
                    onTap: () => _selectTemporaryAddress(true),
                  ),

                  // Temporary address form
                  if (formState.isTemporaryAddress)
                    _TemporaryAddressForm(
                      selectedGovernorate: formState.selectedGovernorate,
                      onGovernorateChanged: _onGovernorateChanged,
                      cityController: _tempCityController,
                      streetController: _tempStreetController,
                      validator: _validateAddress,
                      theme: theme,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );

  Widget _buildNameField(AppLocalizations localizations, ThemeData theme) =>
      CustomFormField(
        controller: _fullNameController,
        hint: localizations.enter_full_name_text,
        theme: theme,
        validator: _validateName,
      );

  Widget _buildPhoneField(AppLocalizations localizations, ThemeData theme) =>
      CustomFormField(
        controller: _phoneController,
        hint: localizations.phone_number_text,
        theme: theme,
        validator: _validatePhone,
        keyboardType: TextInputType.phone,
      );

  Widget _buildPriceSection(
    BuildContext context,
    AppLocalizations localizations,
    ThemeData theme,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(localizations.prices_text, style: theme.textTheme.titleMedium),
      SizedBox(height: 12.toH),

      // Subtotal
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

      // Shipping and Total with Bloc
      BlocConsumer<CheckoutCubit, CheckoutState>(
        listener: (context, state) {
          if (state.shippingFeeStatus == RequestStatus.success &&
              state.shippingFee != null) {
            _formStateNotifier.value = _formStateNotifier.value.copyWith(
              shippingFee: state.shippingFee,
              isLoadingShipping: false,
            );
          } else if (state.shippingFeeStatus == RequestStatus.failure) {
            _formStateNotifier.value = _formStateNotifier.value.copyWith(
              isLoadingShipping: false,
            );
          } else if (state.shippingFeeStatus == RequestStatus.loading) {
            _formStateNotifier.value = _formStateNotifier.value.copyWith(
              isLoadingShipping: true,
            );
          }
        },
        builder: (context, state) => ValueListenableBuilder<_CheckoutFormState>(
          valueListenable: _formStateNotifier,
          builder: (context, formState, _) {
            final double subtotal = double.tryParse(widget.totalPrice) ?? 0;
            final double shipping = double.tryParse(formState.shippingFee) ?? 0;
            final double total = subtotal + shipping;

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      localizations.shipping_fee_text,
                      style: theme.textTheme.bodyMedium,
                    ),
                    formState.isLoadingShipping
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            '${formState.shippingFee} ${localizations.egp_text}',
                            style: theme.textTheme.bodyMedium,
                          ),
                  ],
                ),
                const CustomDivier(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
        ),
      ),
    ],
  );

  Widget _buildSubmitButton(
    BuildContext context,
    AppLocalizations localizations,
  ) => BlocConsumer<CheckoutCubit, CheckoutState>(
    listener: (context, state) {
      if (state.checkoutStatus == RequestStatus.success) {
        getIt<CartCubit>().getCart();
        CustomSnackBar.show(context, state.message ?? '');
        Navigator.pop(context);
      } else if (state.checkoutStatus == RequestStatus.failure) {
        CustomSnackBar.show(
          context,
          state.errorMessage ?? localizations.error_occurred_text,
        );
      }
    },
    builder: (context, state) {
      final isLoading = state.checkoutStatus == RequestStatus.loading;
      return SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: 16.toW,
            end: 16.toW,
            bottom: 6.toH,
          ),
          child: CustomButton(
            text: isLoading
                ? const CustomLoadingIndicator()
                : Text(localizations.confirm_order_button_text),
            onPressed: isLoading ? null : _submitOrder,
          ),
        ),
      );
    },
  );
}

// ==================== EXTRACTED WIDGETS ====================

class _AddressRadioTile extends StatelessWidget {
  const _AddressRadioTile({
    required this.address,
    required this.isSelected,
    required this.onTap,
  });
  final Address address;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Radio<Address>(value: address),
    title: Text(address.nameAddress),
    subtitle: Text(address.address),
    onTap: onTap,
  );
}

class _TemporaryAddressRadioTile extends StatelessWidget {
  const _TemporaryAddressRadioTile({
    required this.isSelected,
    required this.onTap,
  });
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Radio<bool>(value: true),
      title: Text(localizations.temporary_address_text),
      onTap: onTap,
    );
  }
}

class _TemporaryAddressForm extends StatelessWidget {
  const _TemporaryAddressForm({
    required this.selectedGovernorate,
    required this.onGovernorateChanged,
    required this.cityController,
    required this.streetController,
    required this.validator,
    required this.theme,
  });
  final String? selectedGovernorate;
  final ValueChanged<String?> onGovernorateChanged;
  final TextEditingController cityController;
  final TextEditingController streetController;
  final String? Function(String?) validator;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(top: 8.toH),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            initialValue: selectedGovernorate,
            hint: const Text('Select Governorate'),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.toW,
                vertical: 12.toH,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            items: egyptGovernorates
                .map(
                  (String value) => DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  ),
                )
                .toList(),
            onChanged: onGovernorateChanged,
            validator: (value) => value == null || value.isEmpty
                ? localizations.required_text
                : null,
          ),
          SizedBox(height: 12.toH),
          Row(
            children: [
              Expanded(
                child: CustomFormField(
                  controller: cityController,
                  hint: 'city',
                  theme: theme,
                  inputFormatters: [AddressFormatter()],
                  validator: validator,
                ),
              ),
              SizedBox(width: 6.toW),
              Expanded(
                child: CustomFormField(
                  controller: streetController,
                  hint: 'street',
                  theme: theme,
                  inputFormatters: [AddressFormatter()],
                  validator: validator,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
