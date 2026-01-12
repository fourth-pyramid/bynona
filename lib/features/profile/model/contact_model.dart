class ContactModel {
  ContactModel({
    this.email,
    this.phone,
    this.whatsapp,
    this.facebook,
    this.address,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
    email: json['email'],
    phone: json['phone'],
    whatsapp: json['whatsapp'],
    facebook: json['facebook'],
    address: json['address'],
  );
  final String? email;
  final String? phone;
  final String? whatsapp;
  final String? facebook;
  final String? address;
}
