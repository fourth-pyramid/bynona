class Address {
  Address({
    required this.id,
    required this.nameAddress,
    required this.address,
    this.governorate,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json['id'],
    nameAddress: json['name_address'],
    address: json['address'],
    governorate: json['governorate'],
  );

  final int id;
  final String nameAddress;
  final String address;
  final String? governorate;
}
