import 'package:flutter/material.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../../core/service/dio_helper.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/utils/governorates_data.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/custom_loading_indicator.dart';
import '../model/address_model.dart';
import 'add_new_address.dart';

final List<String> egyptGovernorates = egyptGovernoratesList
    .map((e) => e.name)
    .toList();

class ChangeAddress extends StatefulWidget {
  const ChangeAddress({super.key});

  @override
  State<ChangeAddress> createState() => _ChangeAddressState();
}

class _ChangeAddressState extends State<ChangeAddress> {
  late final ValueNotifier<Future<List<Address>>> _addressesNotifier;

  List<String> governorates = egyptGovernorates;
  bool isGovernoratesLoading = false;

  @override
  void initState() {
    super.initState();
    _addressesNotifier = ValueNotifier(fetchAddresses());
  }

  @override
  void dispose() {
    _addressesNotifier.dispose();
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
    required String governorate,
  }) async {
    try {
      await DioHelper.postData(
        url: 'address/create',
        data: {
          'name_address': nameAddress,
          'address': address,
          'governorate': governorate,
        },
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
    required String governorate,
  }) async {
    try {
      await DioHelper.putData(
        url: 'address/update',
        data: {
          'address_id': id.toString(),
          'name_address': nameAddress,
          'address': address,
          'governorate': governorate,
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
    _addressesNotifier.value = fetchAddresses();
  }

  void _confirmDeleteAddress(Address address) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.delete_address_title_text),
        content: Text(
          '${context.l10n.delete_confirmation_message_text} "${address.nameAddress}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.cancel_text),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await deleteAddress(address.id);
              if (success) _refreshAddresses();
            },
            child: Text(context.l10n.delete_text),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    floatingActionButton: FloatingActionButton(
      onPressed: () async {
        final result = await navigateWithTransition<bool>(
          context,
          const AddNewAddress(),
          type: TransitionType.fade,
        );
        if (result == true) {
          _refreshAddresses();
        }
      },
      child: const Icon(Icons.add),
    ),
    appBar: AppBar(title: Text(context.l10n.your_addresses_text)),
    body: InternetStateManager(
      onRestoreInternetConnection: _refreshAddresses,
      child: ValueListenableBuilder<Future<List<Address>>>(
        valueListenable: _addressesNotifier,
        builder: (context, future, _) => FutureBuilder<List<Address>>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CustomLoadingIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text(context.l10n.no_addresses_yet_text));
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
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.0.toH),
                      child: ListTile(
                        leading: Icon(
                          Icons.location_on,
                          size: 30.toW,
                          color: context.theme.colorScheme.primary,
                        ),
                        title: Text(
                          address.nameAddress,
                          style: context.theme.textTheme.titleMedium,
                        ),
                        subtitle: Text(
                          address.address,
                          style: context.theme.textTheme.bodyMedium,
                        ),
                        onTap: () async {
                          final result = await navigateWithTransition<bool>(
                            context,
                            AddNewAddress(address: address),
                            type: TransitionType.fade,
                          );
                          if (result == true) {
                            _refreshAddresses();
                          }
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    ),
  );
}
