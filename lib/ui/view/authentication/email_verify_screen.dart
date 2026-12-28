import 'package:bloc_api/core/service/urls.dart';
import 'package:bloc_api/ui/theme/app_theme.dart';
import 'package:bloc_api/ui/view/authentication/login_screen.dart';
import 'package:bloc_api/ui/widget/common_snackbar.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../core/bloc/auth/otp_verify_bloc/otp_verify_bloc.dart';
import '../../widget/common_button.dart';
import '../../widget/common_textfield.dart';

class EmailVerifiedScreen extends StatefulWidget {
  final bool isSignUp;
  final String email;

  const EmailVerifiedScreen({
    super.key,
    required this.email,
    required this.isSignUp,
  });

  @override
  State<EmailVerifiedScreen> createState() => _EmailVerifiedScreenState();
}

class _EmailVerifiedScreenState extends State<EmailVerifiedScreen> {
  final otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verify Email"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mark_email_read_outlined,
                    size: 36,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Check your email",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "We have sent a verification OTP to",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.email,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                CustomField(
                  controller: otpController,
                  label: "Verification Code",
                  hint: "Enter OTP",
                  prefixIcon: const Icon(Icons.pin_outlined,
                      color: AppTheme.textSecondary, size: 20),
                  autofillHints: const [AutofillHints.oneTimeCode],
                  keyboardType: TextInputType.number,
                  isBottomSpace: true,
                ),
                const SizedBox(height: 8),
                BlocConsumer<OtpVerifyBloc, OtpVerifyState>(
                  listener: (context, state) {
                    if (state is OtpVerifySuccess) {
                      showSnackBar(
                        context: context,
                        isError: false,
                        message: state.otpVerifyModel.message ??
                            "Email verified successfully",
                      );
                      Get.offAll(() => const LoginPage());
                    } else if (state is OtpVerifyFailed) {
                      showSnackBar(
                        context: context,
                        isError: true,
                        message: state.error,
                      );
                    }
                  },
                  builder: (context, state) {
                    return CustomBtn(
                      loading: state is OtpVerifyLoading,
                      name: "Verify & Continue",
                      onTap: () {
                        if (otpController.text.trim().isEmpty) {
                          showSnackBar(
                            context: context,
                            isError: true,
                            message: "Please enter the OTP",
                          );
                          return;
                        }
                        BlocProvider.of<OtpVerifyBloc>(context).add(
                          UserOtpEvent(
                            url: Urls.verifyEmail,
                            body: {
                              "email": widget.email,
                              "otp": otpController.text.trim(),
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
