import 'package:flutter/material.dart';
import 'package:gocarbupro/services/auth_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:sizer/sizer.dart';
import 'package:gap/gap.dart';

import '../../../../stations.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String type;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.type,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool _loading = false;
  bool _obscure1 = true;
  bool _obscure2 = true;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  Color get primary =>
      widget.type == 'station' ? AppColors.orange : AppColors.purple;

  Color get primaryLight =>
      widget.type == 'station' ? Color(0xFFFF9A6C) : Color(0xFFA78BFA);

  LinearGradient get gradient => LinearGradient(
    colors: widget.type == 'station'
        ? [Color(0xFF1A1A2E), Color(0xFF0F3460), Color(0xFF1A1A2E)]
        : [Color(0xFF1A1A2E), Color(0xFF2D1B69), Color(0xFF1A1A2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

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
                      'Réinitialisation',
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
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5.w),
                          ),
                          padding: EdgeInsets.all(5.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Nouveau mot de passe',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Définissez votre nouveau mot de passe de connexion',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.muted,
                                ),
                              ),
                              SizedBox(height: 30),

                              Text(
                                'Nouveau mot de passe',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 6),
                              proTextField(
                                controller: _passwordController,
                                obscureText: _obscure1,
                                hint: '••••••••',
                                borderColor: primary,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscure1
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    size: 20,
                                  ),
                                  onPressed: () =>
                                      setState(() => _obscure1 = !_obscure1),
                                ),
                              ),

                              SizedBox(height: 20),

                              Text(
                                'Confirmer le mot de passe',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 6),
                              proTextField(
                                controller: _confirmController,
                                obscureText: _obscure2,
                                hint: '••••••••',
                                borderColor: primary,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscure2
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    size: 20,
                                  ),
                                  onPressed: () =>
                                      setState(() => _obscure2 = !_obscure2),
                                ),
                              ),

                              SizedBox(height: 30),

                              GestureDetector(
                                onTap: _loading ? null : _resetPassword,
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
                                          "Réinitialiser",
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

  Future<void> _resetPassword() async {
    final pwd = _passwordController.text;
    final conf = _confirmController.text;

    if (pwd.isEmpty || conf.isEmpty) {
      toast(context, "Veuillez remplir tous les champs", success: false);
      return;
    }

    if (pwd.length < 6) {
      toast(
        context,
        "Le mot de passe doit faire au moins 6 caractères",
        success: false,
      );
      return;
    }

    if (pwd != conf) {
      toast(context, "Les mots de passe ne correspondent pas", success: false);
      return;
    }

    setState(() => _loading = true);
    final response = await AuthService.resetPassword(
      email: widget.email,
      password: pwd,
      passwordConfirmation: conf,
      type: widget.type,
    );
    setState(() => _loading = false);

    if (!mounted) return;

    if (response.success) {
      toast(context, response.message);
      // Retour à la connexion en vidant la pile
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else {
      toast(context, response.message, success: false);
    }
  }
}
