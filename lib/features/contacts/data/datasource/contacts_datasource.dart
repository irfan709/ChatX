import 'package:chatx/features/auth/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_contacts/contact.dart';

class ContactsDatasource {
  final FirebaseFirestore firestore;

  ContactsDatasource({required this.firestore});

  Future<UserModel?> selectContact(Contact contact) async {
    for (var phone in contact.phones) {
      final normalizedContactPhone = normalizeNumber(phone.number);

      final querySnapshot = await firestore
          .collection("users")
          .where("phoneNumber", isEqualTo: normalizedContactPhone)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final user = UserModel.fromMap(querySnapshot.docs.first.data());
        return user;
      }
    }

    return null;
  }

  String normalizeNumber(String number) {
    return number.replaceAll(RegExp(r'[^\d+]'), '').replaceAll(' ', '').trim();
  }
}
