import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpScreen extends ConsumerStatefulWidget {
  final String phoneNumber;
  final String verificationId;

  const OtpScreen({
    super.key,
    required this.phoneNumber,
    required this.verificationId,
  });

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    final smsCode = _otpController.text.toString().trim();

    if (smsCode.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please enter otp")));
      return;
    }

    await ref
        .read(authProvider.notifier)
        .verifyOtp(
          verificationId: widget.verificationId,
          smsCode: smsCode,
          onError: (exception) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(exception.message!)));
          },
        );

    final isSuccess = ref.read(authProvider).isSuccess;

    if (isSuccess) {
      NavigationService.navigateNamed(route: "/setupProfile");
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Text("Enter the code sent to ${widget.phoneNumber}"),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.80,
                child: TextField(
                  controller: _otpController,
                  decoration: InputDecoration(
                    label: Text("Otp"),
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
                onPressed: _verifyOtp,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text("Verify otp"),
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
