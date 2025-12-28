import 'package:flutter/material.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import '../../../core/service/dio_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../l10n/app_localizations.dart';

class Address {
  Address({required this.id, required this.nameAddress, required this.address});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json['id'],
    nameAddress: json['name_address'],
    address: json['address'],
  );

  final int id;
  final String nameAddress;
  final String address;
}

class ChangeAddress extends StatefulWidget {
  const ChangeAddress({super.key});

  @override
  State<ChangeAddress> createState() => _ChangeAddressState();
}

class _ChangeAddressState extends State<ChangeAddress> {
  late Future<List<Address>> addressesFuture;

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    addressesFuture = fetchAddresses();
  }

  @override
  void dispose() {
    _nameFocus.dispose();
    _addressFocus.dispose();
    super.dispose();
  }

  Future<List<Address>> fetchAddresses() async {
    try {
      final response = await DioHelper.getData(url: 'address');
      // ignore: avoid_dynamic_calls
      final List data = response.data['data']['data'];
      return data.map((e) => Address.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> createAddress({
    required String nameAddress,
    required String address,
  }) async {
    try {
      await DioHelper.postData(
        url: 'address/create',
        data: {'name_address': nameAddress, 'address': address},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateAddress({
    required int id,
    required String nameAddress,
    required String address,
  }) async {
    try {
      await DioHelper.putData(
        url: 'address/update',
        data: {
          'address_id': id.toString(),
          'name_address': nameAddress,
          'address': address,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteAddress(int id) async {
    try {
      await DioHelper.deleteData(url: 'address/delete/$id');
      return true;
    } catch (e) {
      return false;
    }
  }

  void _refreshAddresses() {
    setState(() {
      addressesFuture = fetchAddresses();
    });
  }

  void _showAddressDialog({Address? address}) {
    final localizations = AppLocalizations.of(context)!;
    final nameController = TextEditingController(
      text: address?.nameAddress ?? '',
    );
    final addressController = TextEditingController(
      text: address?.address ?? '',
    );
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          address == null
              ? localizations.add_new_address_text
              : localizations.edit_address_title_text,
        ),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomFormField(
                  theme: Theme.of(context),
                  controller: nameController,
                  focusNode: _nameFocus,
                  hint: localizations.address_name_text,
                  validator: (value) => value == null || value.isEmpty
                      ? localizations.required_text
                      : null,
                ),
                SizedBox(height: 12.toH),
                CustomFormField(
                  theme: Theme.of(context),
                  controller: addressController,
                  focusNode: _addressFocus,
                  hint: localizations.address_text,
                  validator: (value) => value == null || value.isEmpty
                      ? localizations.required_text
                      : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel_text),
          ),
          ElevatedButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              Navigator.pop(context);

              bool success;
              if (address == null) {
                // إنشاء جديد
                success = await createAddress(
                  nameAddress: nameController.text,
                  address: addressController.text,
                );
              } else {
                // تعديل
                success = await updateAddress(
                  id: address.id,
                  nameAddress: nameController.text,
                  address: addressController.text,
                );
              }

              if (success) _refreshAddresses();
            },
            child: Text(
              address == null
                  ? localizations.add_text
                  : localizations.edit_text,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAddress(Address address) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.delete_address_title_text),
        content: Text(
          '${localizations.delete_confirmation_message_text} "${address.nameAddress}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel_text),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await deleteAddress(address.id);
              if (success) _refreshAddresses();
            },
            child: Text(localizations.delete_text),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddressDialog(),
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: Text(localizations.your_addresses_text)),
      body: InternetStateManager(
        onRestoreInternetConnection: _refreshAddresses,
        child: FutureBuilder<List<Address>>(
          future: addressesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CustomLoadingIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text(localizations.no_addresses_yet_text));
            }

            final addresses = snapshot.data!;
            return ListView.builder(
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final address = addresses[index];
                return Dismissible(
                  key: Key(address.id.toString()),
                  direction: DismissDirection.endToStart,
                  background: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.toW,
                      vertical: 6.toH,
                    ),
                    child: Container(
                      color: Colors.red,
                      alignment: AlignmentDirectional.centerEnd,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                  ),
                  confirmDismiss: (_) async {
                    _confirmDeleteAddress(address);
                    return false;
                  },
                  child: Card(
                    margin: EdgeInsets.symmetric(
                      horizontal: 8.toW,
                      vertical: 6.toH,
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.location_on,
                        size: 30.toW,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(
                        address.nameAddress,
                        style: theme.textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        address.address,
                        style: theme.textTheme.bodyMedium,
                      ),
                      onTap: () => _showAddressDialog(address: address),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
