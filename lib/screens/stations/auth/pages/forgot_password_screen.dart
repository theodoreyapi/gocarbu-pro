import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:gocarbupro/constants/constants.dart';
import 'package:gocarbupro/screens/stations/auth/pages/pages.dart';
import 'package:gocarbupro/services/auth_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:sizer/sizer.dart';

import '../../../../stations.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final String initialType;

  const ForgotPasswordScreen({super.key, required this.initialType});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  bool _loading = false;
  late String _type;
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Color get primary => _type == 'station' ? AppColors.orange : AppColors.purple;

  Color get primaryLight =>
      _type == 'station' ? Color(0xFFFF9A6C) : Color(0xFFA78BFA);

  LinearGradient get gradient => LinearGradient(
    colors: _type == 'station'
        ? [Color(0xFF1A1A2E), Color(0xFF0F3460), Color(0xFF1A1A2E)]
        : [Color(0xFF1A1A2E), Color(0xFF2D1B69), Color(0xFF1A1A2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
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
                      'Retour',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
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
                        // Card
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5.w),
                          ),
                          padding: EdgeInsets.all(5.w),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                'Mot de passe oublié',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Entrez votre email pour recevoir un code de vérification',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.muted,
                                ),
                              ),
                              SizedBox(height: 20),

                              // Type toggle
                              Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: AppColors.bg,
                                  borderRadius: BorderRadius.circular(3.w),
                                ),
                                child: Row(
                                  children: ['station', 'garage'].map((t) {
                                    final sel = _type == t;

                                    return Expanded(
                                      child: GestureDetector(
                                        onTap: () => setState(() => _type = t),
                                        child: AnimatedContainer(
                                          duration: Duration(milliseconds: 200),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: sel
                                                ? primary
                                                : Colors.transparent,
                                            borderRadius: BorderRadius.circular(
                                              2.w,
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            t == 'station'
                                                ? '⛽ Station'
                                                : '🔧 Garage',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: sel
                                                  ? Colors.white
                                                  : AppColors.muted,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),

                              SizedBox(height: 20),

                              Text(
                                'Email professionnel',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 6),
                              proTextField(
                                controller: _emailController,
                                hint: 'contact@mastation.ci',
                                type: TextInputType.emailAddress,
                                borderColor: primary,
                              ),
                              SizedBox(height: 30),

                              GestureDetector(
                                onTap: _loading
                                    ? null
                                    : () async {
                                        if (_emailController.text.isEmpty) {
                                          toast(
                                            context,
                                            "Veuillez entrer votre email",
                                            success: false,
                                          );
                                          return;
                                        }

                                        setState(() => _loading = true);

                                        final response =
                                            await AuthService.forgotPassword(
                                              email: _emailController.text
                                                  .trim(),
                                              type: _type,
                                            );

                                        setState(() => _loading = false);

                                        if (!mounted) return;

                                        if (response.success) {
                                          toast(context, response.message);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => VerifyOtpScreen(
                                                email: _emailController.text
                                                    .trim(),
                                                type: _type,
                                              ),
                                            ),
                                          );
                                        } else {
                                          toast(
                                            context,
                                            response.message,
                                            success: false,
                                          );
                                        }
                                      },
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
                                      ? CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : Text(
                                          "Envoyer le code",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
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
}
