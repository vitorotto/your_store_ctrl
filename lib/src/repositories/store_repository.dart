import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:your_store_ctrl/src/models/store_model.dart';

class StoreRepository {
  final FirebaseFirestore _db;
  final String _collectionPath = 'store';

  // Injecting Firestore instance
  StoreRepository({FirebaseFirestore? db})
    : _db = db ?? FirebaseFirestore.instance;

  // Save or update store data
  Future<void> saveStoreData(StoreModel store) async {
    try {
      // Using UID from Auth as ID from Firestore document
      await _db
          .collection(_collectionPath)
          .doc(store.uid)
          .set(store.toJSON(), SetOptions(merge: true));
    } catch (e) {
      throw 'Erro ao salvar os dados da loja: $e';
    }
  }

  // Get store data by UID
  Future<StoreModel> getStoreDataByUID(String uid) async {
    try {
      final doc = await _db.collection(_collectionPath).doc(uid).get();
      if (doc.exists) {
        return StoreModel.fromJSON(doc);
      } else {
        throw Error();
      }
    } catch (e) {
      throw 'Erro ao buscar dados desta loja $e';
    }
  }
}
