class StoreModel {
  final String? id;
  final String? imageUrl;
  final String email;
  final String storeName;
  final String ownerName;
  final StoreAdressModel adress;

  StoreModel({
    this.id,
    this.imageUrl,
    required this.email,
    required this.storeName,
    required this.ownerName,
    required this.adress,
  });

  factory StoreModel.fromJSON(Map<String, dynamic> json, {String? id}) {
    return StoreModel(
      id: id,
      imageUrl: json['imageUrl'] as String?,
      email: json['email'],
      storeName: json['storeName'],
      ownerName: json['ownerName'],
      adress: StoreAdressModel.fromJSON(json['adress']),
    );
  }

  Map<String, dynamic> toJSON() {
    return {
      if (imageUrl != null) 'imageUrl': imageUrl,
      'email': email,
      'storeName': storeName,
      'ownerName': ownerName,
      'adress': adress.toJSON(),
    };
  }
}

class StoreAdressModel {
  final String country;
  final String state;
  final String city;
  final String neighborhood;
  final String street;
  final String num;

  StoreAdressModel({
    required this.country,
    required this.state,
    required this.city,
    required this.neighborhood,
    required this.street,
    required this.num,
  });

  factory StoreAdressModel.fromJSON(Map<String, dynamic> json) {
    return StoreAdressModel(
      country: json['country'],
      state: json['state'],
      city: json['city'],
      neighborhood: json['neighborhood'],
      street: json['street'],
      num: json['num'],
    );
  }

  Map<String, dynamic> toJSON() {
    return {
      'country': country,
      'state': state,
      'city': city,
      'neighborhood': neighborhood,
      'street': street,
      'num': num,
    };
  }
}
