import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:gocarbupro/constants/constants.dart';
import 'package:gocarbupro/screens/garages/menu/menu.dart';
import 'package:gocarbupro/services/auth_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:gocarbupro/utils/utils.dart';
import 'package:sizer/sizer.dart';

import '../../../../stations.dart';
import '../../menu/menu.dart';
import '../auth.dart';

class StationLoginScreen extends StatefulWidget {
  const StationLoginScreen({super.key});

  @override
  State<StationLoginScreen> createState() => _StationLoginScreenState();
}

class _StationLoginScreenState extends State<StationLoginScreen> {
  bool _obscure = true;
  bool _loading = false;
  String _type = 'station';

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 🎯 THEME DYNAMIQUE
  Color get primary => _type == 'station' ? AppColors.orange : AppColors.purple;

  Color get primaryLight =>
      _type == 'station' ? Color(0xFFFF9A6C) : Color(0xFFA78BFA);

  IconData get icon =>
      _type == 'station' ? Icons.local_gas_station : Icons.build;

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
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                children: [
                  // Logo
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [primary, primaryLight]),
                      borderRadius: BorderRadius.circular(3.w),
                      boxShadow: [
                        BoxShadow(
                          color: primary.withValues(alpha: .4),
                          blurRadius: 24,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 36),
                  ),
                  SizedBox(height: 14),
                  Text(
                    AppConstants.appName,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Espace partenaires stations, garages & services',
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white.withValues(alpha: .6),
                    ),
                  ),
                  Gap(3.h),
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
                          'Connexion',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Accédez à votre espace professionnel',
                          style: TextStyle(
                            fontSize: 15.sp,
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
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: sel ? primary : Colors.transparent,
                                      borderRadius: BorderRadius.circular(2.w),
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
                          borderColor: _type == 'station'
                              ? AppColors.orange
                              : AppColors.purple,
                        ),
                        SizedBox(height: 14),

                        Text(
                          'Mot de passe',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6),
                        proTextField(
                          controller: _passwordController,
                          obscureText: _obscure,
                          hint: '••••••••',
                          borderColor: _type == 'station'
                              ? AppColors.orange
                              : AppColors.purple,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 20,
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                        ),
                        SizedBox(height: 8),
                        Align(
                          alignment: .centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => ForgotPasswordScreen(
                                        initialType: _type,
                                      ),
                                ),
                              );
                            },
                            child: Text(
                              'Mot de passe oublié ?',
                              style: TextStyle(
                                fontSize: 12,
                                color: _type == 'station'
                                    ? AppColors.orange
                                    : AppColors.purple,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        GestureDetector(
                          onTap: _loading
                              ? null
                              : () async {
                                  if (_emailController.text.isEmpty ||
                                      _passwordController.text.isEmpty) {
                                    toast(
                                      context,
                                      "Veuillez remplir tous les champs",
                                      success: false,
                                    );
                                    return;
                                  }

                                  setState(() => _loading = true);

                                  final response = await AuthService.login(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text,
                                    type: _type,
                                  );

                                  setState(() => _loading = false);

                                  if (!mounted) return;

                                  if (response.success &&
                                      response.data != null) {
                                    // Sauvegarder l'utilisateur en session
                                    await SharedPreferencesHelper().saveUser(
                                      response.data!.owner,
                                    );

                                    toast(context, response.message);

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => _type == 'station'
                                            ? StationMainScreen()
                                            : GarageMainScreen(),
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
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text(
                                    "Se connecter",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        SizedBox(height: 16),
                        /* Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.muted,
                              ),
                              children: [
                                TextSpan(text: 'Pas encore partenaire ? '),
                                TextSpan(
                                  text: 'Rejoindre',
                                  style: TextStyle(
                                    color: _type == 'station'
                                        ? AppColors.orange
                                        : AppColors.purple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),*/
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
