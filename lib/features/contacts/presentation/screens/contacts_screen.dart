import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/features/contacts/presentation/riverpod/contacts_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsScreen extends ConsumerStatefulWidget {
  const ContactsScreen({super.key});

  @override
  ConsumerState<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends ConsumerState<ContactsScreen> {
  List<Contact> _contacts = [];
  String _statusMessage = "Press button to check contacts permission";

  @override
  void initState() {
    super.initState();
    _handleContactsPermission();
  }

  Future<void> _handleContactsPermission() async {
    final status = await Permission.contacts.status;

    if (status.isGranted) {
      _loadContacts();
      setState(
        () => _statusMessage = "Contacts permission is already granted.",
      );
      return;
    }

    if (status.isDenied) {
      final shouldShowRationale =
          await Permission.contacts.shouldShowRequestRationale;

      if (shouldShowRationale) {
        final proceed = await _showRationaleDialog();
        if (!proceed) return;
      }

      final result = await Permission.contacts.request();
      _handlePermissionResult(result);
      return;
    }

    if (status.isPermanentlyDenied) {
      _showSettingsDialog();
      return;
    }

    if (status.isRestricted || status.isLimited) {
      setState(
        () => _statusMessage = "Contacts access is restricted or limited.",
      );
      return;
    }
  }

  void _handlePermissionResult(PermissionStatus result) {
    if (result.isGranted) {
      _loadContacts();
      setState(() => _statusMessage = "Contacts permission granted.");
    } else if (result.isDenied) {
      setState(
        () => _statusMessage = "Contacts permission denied. You can try again.",
      );
    } else if (result.isPermanentlyDenied) {
      _showSettingsDialog();
    } else {
      setState(() => _statusMessage = "Unhandled permission status: $result");
    }
  }

  Future<bool> _showRationaleDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Contacts Permission Required"),
            content: const Text(
              "This app needs access to your contacts to display them.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text("Allow"),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Permission Permanently Denied"),
        content: const Text(
          "Contacts access has been permanently denied. Please open app settings to enable it.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await openAppSettings();
            },
            child: const Text("Open Settings"),
          ),
        ],
      ),
    );
  }

  Future<void> _loadContacts() async {
    final contacts = await FlutterContacts.getContacts(
      withProperties: true,
      withThumbnail: false,
    );
    setState(() {
      _contacts = contacts;
    });
  }

  void _onContactTap(Contact contact) async {
    final user = await ref.read(contactsProvider).selectContact(contact);

    if (user == null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("This contact is not registered")),
      );
      return;
    }

    NavigationService.navigateNamed(route: "chat", arguments: user);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contacts")),
      body: Column(
        children: [
          Text(_statusMessage),
          const SizedBox(height: 10),
          _contacts.isEmpty
              ? const Expanded(
                  child: Center(child: Text("No contacts loaded.")),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: _contacts.length,
                    itemBuilder: (context, index) {
                      final contact = _contacts[index];
                      return ListTile(
                        title: Text(contact.displayName),
                        subtitle: contact.phones.isNotEmpty
                            ? Text(contact.phones[0].normalizedNumber)
                            : const Text("No phone number"),
                        onTap: () => _onContactTap(contact),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
