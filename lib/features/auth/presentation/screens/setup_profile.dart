import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SetupProfile extends ConsumerStatefulWidget {
  const SetupProfile({super.key});

  @override
  ConsumerState<SetupProfile> createState() => _SetupProfileState();
}

class _SetupProfileState extends ConsumerState<SetupProfile> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _saveUser() async {
    final name = _nameController.text.toString();
    final bio = _bioController.text.toString();

    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Name cannot be empty")));
      return;
    }

    final fcm = await FirebaseMessaging.instance.getToken();
    await ref.read(authProvider.notifier).saveUser(name, bio, fcm ?? '');
    final _ = await ref.refresh(currentUserProvider.future);

    final isSuccess = ref.read(authProvider).isSuccess;

    if (isSuccess) {
      NavigationService.navigateNamedAndRemoveUntil(route: "/");
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.80,
                child: TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    label: Text("Name"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  textInputAction: TextInputAction.next,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.80,
                height: MediaQuery.of(context).size.height * 0.30,
                child: TextField(
                  controller: _bioController,
                  maxLines: null,
                  minLines: null,
                  expands: true,
                  decoration: InputDecoration(
                    label: Text("Name"),
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  textInputAction: TextInputAction.done,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _saveUser,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text("Finish setup"),
              ),
              const SizedBox(height: 10),
              state.isLoading
                  ? const CircularProgressIndicator()
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
