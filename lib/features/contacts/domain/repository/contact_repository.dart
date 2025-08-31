import 'package:flutter_contacts/contact.dart';

import '../../../auth/data/model/user_model.dart';

abstract class ContactsRepository {
  Future<UserModel?> selectContact(Contact contact);
}
