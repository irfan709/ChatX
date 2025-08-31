import 'package:chatx/features/contacts/domain/repository/contact_repository.dart';
import 'package:flutter_contacts/contact.dart';

import '../../../auth/data/model/user_model.dart';

class ContactsUseCase {
  final ContactsRepository repository;

  ContactsUseCase({required this.repository});

  Future<UserModel?> selectContact(Contact contact) {
    return repository.selectContact(contact);
  }
}
