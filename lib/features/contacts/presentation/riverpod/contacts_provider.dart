import 'package:chatx/features/contacts/data/datasource/contacts_datasource.dart';
import 'package:chatx/features/contacts/data/repository/contacts_repository_impl.dart';
import 'package:chatx/features/contacts/domain/repository/contact_repository.dart';
import 'package:chatx/features/contacts/domain/usecase/contacts_usecase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_contacts/contact.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/data/model/user_model.dart';

class ContactsProvider {
  final ContactsUseCase useCase;

  ContactsProvider({required this.useCase});

  Future<UserModel?> selectContact(Contact contact) {
    return useCase.selectContact(contact);
  }
}

final contactDatasourceProvider = Provider(
  (ref) => ContactsDatasource(firestore: FirebaseFirestore.instance),
);

final contactsRepositoryProvider = Provider<ContactsRepository>((ref) {
  final datasource = ref.read(contactDatasourceProvider);
  return ContactsRepositoryImpl(datasource: datasource);
});

final contactsUseCaseProvider = Provider((ref) {
  final repository = ref.read(contactsRepositoryProvider);
  return ContactsUseCase(repository: repository);
});

final contactsProvider = Provider((ref) {
  final useCase = ref.read(contactsUseCaseProvider);
  return ContactsProvider(useCase: useCase);
});
