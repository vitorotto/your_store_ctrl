import 'package:cloud_firestore/cloud_firestore.dart';

class StoreModel {
  final String uid;
  final String? imageUrl;
  final String email;
  final String storeName;
  final String ownerName;
  final StoreAdressModel adress;

  StoreModel({
    required this.uid,
    this.imageUrl,
    required this.email,
    required this.storeName,
    required this.ownerName,
    required this.adress,
  });

  factory StoreModel.fromJSON(DocumentSnapshot doc) {
    return StoreModel(
      uid: doc['uid'],
      imageUrl: doc['imageUrl'] as String?,
      email: doc['email'],
      storeName: doc['storeName'],
      ownerName: doc['ownerName'],
      adress: StoreAdressModel.fromJSON(doc['adress']),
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
