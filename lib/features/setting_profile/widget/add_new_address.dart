import 'package:flutter/material.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/utils/governorates_data.dart';
import '../../../core/utils/address_formatter.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../core/service/dio_helper.dart';
import '../model/address_model.dart';

class AddNewAddress extends StatefulWidget {
  const AddNewAddress({super.key, this.address});
  final Address? address;

  @override
  State<AddNewAddress> createState() => _AddNewAddressState();
}

class _AddNewAddressState extends State<AddNewAddress> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _cityController;
  late TextEditingController _streetController;

  final ValueNotifier<String?> _selectedGovernorateNotifier =
      ValueNotifier<String?>(null);
  final ValueNotifier<bool> _isLoadingNotifier = ValueNotifier<bool>(false);

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _cityFocus = FocusNode();
  final FocusNode _streetFocus = FocusNode();

  final List<String> governorates = egyptGovernoratesList
      .map((e) => e.name)
      .toList();

  @override
  void initState() {
    super.initState();
    String? initialGovernorate;
    String initialAddressText = widget.address?.address ?? '';

    if (widget.address != null) {
      for (final gov in governorates) {
        if (initialAddressText.startsWith('$gov - ')) {
          initialGovernorate = gov;
          initialAddressText = initialAddressText.substring(gov.length + 3);
          break;
        } else if (initialAddressText == gov) {
          initialGovernorate = gov;
          initialAddressText = '';
          break;
        }
      }

      if (initialGovernorate == null &&
          widget.address!.governorate != null &&
          governorates.contains(widget.address!.governorate)) {
        initialGovernorate = widget.address!.governorate;
      }
    }

    _nameController = TextEditingController(text: widget.address?.nameAddress);
    _cityController = TextEditingController();
    _streetController = TextEditingController();
    _selectedGovernorateNotifier.value = initialGovernorate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _streetController.dispose();
    _nameFocus.dispose();
    _cityFocus.dispose();
    _streetFocus.dispose();
    _selectedGovernorateNotifier.dispose();
    _isLoadingNotifier.dispose();
    super.dispose();
  }

  Future<bool> _submitForm() async {
    if (!_formKey.currentState!.validate()) return false;
    if (_selectedGovernorateNotifier.value == null) return false;

    final fullAddress =
        '${_selectedGovernorateNotifier.value} - ${_cityController.text} - ${_streetController.text}';

    try {
      if (widget.address == null) {
        await DioHelper.postData(
          url: 'address/create',
          data: {
            'name_address': _nameController.text,
            'address': fullAddress,
            'governorate': _selectedGovernorateNotifier.value,
          },
        );
      } else {
        await DioHelper.putData(
          url: 'address/update',
          data: {
            'address_id': widget.address!.id.toString(),
            'name_address': _nameController.text,
            'address': fullAddress,
            'governorate': _selectedGovernorateNotifier.value,
          },
        );
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.address == null
              ? localizations.add_new_address_text
              : localizations.edit_address_title_text,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.toW),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomFormField(
                      theme: theme,
                      controller: _nameController,
                      focusNode: _nameFocus,
                      hint: localizations.address_name_text,
                      validator: (value) => value == null || value.isEmpty
                          ? localizations.required_text
                          : null,
                    ),
                  ),
                  SizedBox(width: 8.toW),
                  Expanded(
                    child: ValueListenableBuilder<String?>(
                      valueListenable: _selectedGovernorateNotifier,
                      builder: (context, selectedGovernorate, _) =>
                          DropdownButtonFormField<String>(
                            initialValue: selectedGovernorate,
                            decoration: InputDecoration(
                              labelText: 'المحافظة',
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.toW,
                                vertical: 12.toH,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            items: governorates
                                .map(
                                  (String value) => DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              _selectedGovernorateNotifier.value = val;
                            },
                            validator: (value) => value == null || value.isEmpty
                                ? localizations.required_text
                                : null,
                          ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.toH),
              CustomFormField(
                theme: theme,
                controller: _cityController,
                focusNode: _cityFocus,
                hint: 'المدينه',
                inputFormatters: [AddressFormatter()],
                validator: (value) => value == null || value.isEmpty
                    ? localizations.required_text
                    : null,
              ),
              SizedBox(height: 12.toH),
              CustomFormField(
                theme: theme,
                controller: _streetController,
                focusNode: _streetFocus,
                hint: 'الشارع',
                inputFormatters: [AddressFormatter()],
                validator: (value) => value == null || value.isEmpty
                    ? localizations.required_text
                    : null,
              ),
              SizedBox(height: 24.toH),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 16.0,
            end: 16.0,
            bottom: 16.0,
          ),
          child: ValueListenableBuilder<bool>(
            valueListenable: _isLoadingNotifier,
            builder: (context, isLoading, _) => CustomButton(
              isLoading: isLoading,
              onPressed: () async {
                _isLoadingNotifier.value = true;

                try {
                  final success = await _submitForm();
                  if (success && context.mounted) {
                    Navigator.pop(context, true);
                  }
                } finally {
                  _isLoadingNotifier.value = false;
                }
              },
              text: Text(
                widget.address == null
                    ? localizations.add_text
                    : localizations.edit_text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
