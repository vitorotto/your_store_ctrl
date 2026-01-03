import 'package:flutter/foundation.dart';
import 'package:your_store_ctrl/src/models/store_model.dart';
import 'package:your_store_ctrl/src/repositories/auth_repository.dart';
import 'package:your_store_ctrl/src/repositories/store_repository.dart';

class RegisterViewModel extends ChangeNotifier {
  final AuthRepository authRepo;
  final StoreRepository storeRepo;

  RegisterViewModel(this.authRepo, this.storeRepo);

  Future<void> registerStore({
    required String email,
    required String password,
    required String storeName,
    required String ownerName,
    required String country,
    required String state,
    required String city,
    required String neighborhood,
    required String street,
    required String num,
  }) async {
    try {
      // Create account on Firebase Auth
      await authRepo.createNewUserStoreWithEmailAndPassword(
        emailAddress: email,
        password: password,
      );

      // get current user uid
      final uid = authRepo.currentUser?.uid;
      if (uid != null) {
        // create object Model
        final newStore = StoreModel(
          uid: uid,
          email: email,
          storeName: storeName,
          ownerName: ownerName,
          adress: StoreAdressModel(
            country: country,
            state: state,
            city: city,
            neighborhood: neighborhood,
            street: street,
            num: num,
          ),
        );

        // Save the new store on Firestore database
        await storeRepo.saveStoreData(newStore);
      }
    } catch (e) {
      rethrow;
    }
  }
}
