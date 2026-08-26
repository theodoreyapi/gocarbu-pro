import 'package:flutter/material.dart';
import 'package:gocarbupro/screens/stations/auth/pages/pages.dart';
import 'package:gocarbupro/services/auth_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:pinput/pinput.dart';
import 'package:sizer/sizer.dart';
import 'package:gap/gap.dart';

import '../../../../stations.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String email;
  final String type;
  const VerifyOtpScreen({super.key, required this.email, required this.type});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  bool _loading = false;
  final TextEditingController _pinController = TextEditingController();

  Color get primary => widget.type == 'station' ? AppColors.orange : AppColors.purple;
  Color get primaryLight => widget.type == 'station' ? Color(0xFFFF9A6C) : Color(0xFFA78BFA);

  LinearGradient get gradient => LinearGradient(
    colors: widget.type == 'station'
        ? [Color(0xFF1A1A2E), Color(0xFF0F3460), Color(0xFF1A1A2E)]
        : [Color(0xFF1A1A2E), Color(0xFF2D1B69), Color(0xFF1A1A2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.bg,
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: primary, width: 2),
      borderRadius: BorderRadius.circular(12),
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                    ),
                    Text(
                      'Vérification',
                      style: TextStyle(color: Colors.white, fontSize: 16.sp, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5.w),
                          ),
                          padding: EdgeInsets.all(5.w),
                          child: Column(
                            children: [
                              Text(
                                'Vérification OTP',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Entrez le code envoyé à\n${widget.email}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.muted,
                                ),
                              ),
                              SizedBox(height: 30),

                              Pinput(
                                length: 6,
                                controller: _pinController,
                                defaultPinTheme: defaultPinTheme,
                                focusedPinTheme: focusedPinTheme,
                                onCompleted: (pin) => _verify(pin),
                              ),

                              SizedBox(height: 30),

                              GestureDetector(
                                onTap: _loading ? null : () => _verify(_pinController.text),
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(vertical: 14),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [primary, primaryLight],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignment: Alignment.center,
                                  child: _loading
                                      ? CircularProgressIndicator(color: Colors.white)
                                      : Text(
                                          "Valider",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),

                              SizedBox(height: 20),

                              TextButton(
                                onPressed: _loading ? null : _resendOtp,
                                child: Text(
                                  "Renvoyer le code",
                                  style: TextStyle(
                                    color: primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _verify(String pin) async {
    if (pin.length < 6) {
      toast(context, "Veuillez entrer le code complet", success: false);
      return;
    }

    setState(() => _loading = true);
    final response = await AuthService.verifyOtp(email: widget.email, otp: pin);
    setState(() => _loading = false);

    if (!mounted) return;

    if (response.success) {
      toast(context, response.message);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResetPasswordScreen(
            email: widget.email,
            type: widget.type,
          ),
        ),
      );
    } else {
      toast(context, response.message, success: false);
    }
  }

  Future<void> _resendOtp() async {
    setState(() => _loading = true);
    final response = await AuthService.forgotPassword(email: widget.email, type: widget.type);
    setState(() => _loading = false);

    if (!mounted) return;

    if (response.success) {
      toast(context, "Nouveau code envoyé");
    } else {
      toast(context, response.message, success: false);
    }
  }
}
