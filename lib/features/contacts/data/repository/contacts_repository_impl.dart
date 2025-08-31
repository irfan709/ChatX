import 'package:chatx/features/contacts/data/datasource/contacts_datasource.dart';
import 'package:chatx/features/contacts/domain/repository/contact_repository.dart';
import 'package:flutter_contacts/contact.dart';

import '../../../auth/data/model/user_model.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsDatasource datasource;

  ContactsRepositoryImpl({required this.datasource});

  @override
  Future<UserModel?> selectContact(Contact contact) {
    return datasource.selectContact(contact);
  }
}
