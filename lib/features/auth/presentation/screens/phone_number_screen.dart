import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhoneNumberScreen extends ConsumerStatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  ConsumerState<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends ConsumerState<PhoneNumberScreen> {
  final TextEditingController _phoneController = TextEditingController();
  String _countryCode = "+91";

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    final number = _phoneController.text.toString().trim();
    final phoneNumber = '$_countryCode$number';

    if (number.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please enter a phone number")));
      return;
    }

    await ref
        .read(authProvider.notifier)
        .sendOtp(
          phoneNumber: phoneNumber,
          verificationFailed: (exception) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(exception.message!)));
          },
          codeSent: (verificationId) {
            NavigationService.navigateNamed(
              route: "/otpScreen",
              arguments: {
                "phoneNumber": phoneNumber,
                "verificationId": verificationId,
              },
            );
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              CountryCodePicker(
                onChanged: (country) {
                  setState(() {
                    _countryCode = country.dialCode!;
                  });
                },
                initialSelection: 'IN',
                favorite: ['+91', 'IN'],
                showCountryOnly: false,
                showOnlyCountryWhenClosed: false,
                alignLeft: false,
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.80,
                child: TextField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    label: Text("Phone"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _sendOtp,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text("Send otp"),
              ),
              const SizedBox(height: 10),
              authState.isLoading
                  ? const CircularProgressIndicator()
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
