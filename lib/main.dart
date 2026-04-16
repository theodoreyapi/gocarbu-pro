import 'package:flutter/material.dart';
import 'package:gocarbupro/constants/constants.dart';
import 'package:gocarbupro/screens/stations/auth/auth.dart';
import 'package:gocarbupro/utils/utils.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper().init();
  await initializeDateFormatting('fr_FR', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: Color(0xFFF8FAFC),
            textTheme: GoogleFonts.aBeeZeeTextTheme(),
            useMaterial3: true,
          ),
          home: StationLoginScreen(),
        );
      },
    );
  }
}
