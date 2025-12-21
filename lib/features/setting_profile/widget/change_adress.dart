import 'package:flutter/material.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import '../../../core/service/dio_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../core/utils/widgets/custom_modal_sheet.dart';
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

  @override
  void initState() {
    super.initState();
    addressesFuture = fetchAddresses();
  }

  Future<List<Address>> fetchAddresses() async {
    try {
      final response = await DioHelper.getData(url: 'address');
      final List data =
          response.data['data']['data']; // ignore: avoid_dynamic_calls
      return data.map((e) => Address.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  void _refreshAddresses() {
    setState(() {
      addressesFuture = fetchAddresses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showCustomModalBottomSheet(
            context: context,
            builder: (context) => const SizedBox.shrink(),
          );
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: Text(localizations.your_addresses_text)),
      body: InternetStateManager(
        onRestoreInternetConnection: () {
          _refreshAddresses();
        },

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
                return Card(
                  margin: EdgeInsets.symmetric(
                    horizontal: 8.toW,
                    vertical: 6.toH,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.toW,
                      vertical: 18.toH,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 30.toW,
                          color: theme.colorScheme.primary,
                        ),
                        SizedBox(width: 10.toW),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                address.nameAddress,
                                style: theme.textTheme.titleMedium,
                              ),
                              SizedBox(height: 6.toH),
                              Text(
                                address.address,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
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
