import 'package:flutter/material.dart';
import 'package:gocarbupro/screens/garages/home/home.dart';
import 'package:gocarbupro/screens/garages/profile/profile.dart';
import 'package:gocarbupro/screens/garages/promos/promo.dart';
import 'package:gocarbupro/screens/garages/rdv/rdv.dart';
import 'package:gocarbupro/screens/garages/services/service.dart';
import 'package:gocarbupro/themes/theme.dart';

class GarageMainScreen extends StatefulWidget {
  const GarageMainScreen({super.key});

  @override
  State<GarageMainScreen> createState() => _GarageMainScreenState();
}

class _GarageMainScreenState extends State<GarageMainScreen> {
  int _idx = 0;
  final _screens = [
    GarageDashboard(),
    GarageAppointmentsScreen(),
    GarageServicesScreen(),
    GaragePromosScreen(),
    GarageProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.purpleL,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.purple),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today, color: AppColors.purple),
            label: 'RDV',
          ),
          NavigationDestination(
            icon: Icon(Icons.build_outlined),
            selectedIcon: Icon(Icons.build, color: AppColors.purple),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_offer_outlined),
            selectedIcon: Icon(Icons.local_offer, color: AppColors.purple),
            label: 'Promos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.purple),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
