import 'package:flutter/material.dart';
import 'package:gocarbupro/screens/stations/price/price.dart';
import 'package:gocarbupro/screens/stations/profile/profile.dart';
import 'package:gocarbupro/screens/stations/promos/promo.dart';
import 'package:gocarbupro/screens/stations/stats/stats.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../home/home.dart';

class StationMainScreen extends StatefulWidget {
  const StationMainScreen({super.key});

  @override
  State<StationMainScreen> createState() => _StationMainScreenState();
}

class _StationMainScreenState extends State<StationMainScreen> {
  int _idx = 0;
  final _screens = [
    StationDashboard(),
    StationStatsScreen(),
    StationFuelPricesScreen(),
    StationPromosScreen(),
    StationProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.orangeL,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: AppColors.orange),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart, color: AppColors.orange),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_gas_station_outlined),
            selectedIcon: Icon(Icons.local_gas_station, color: AppColors.orange),
            label: 'Prix',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_offer_outlined),
            selectedIcon: Icon(Icons.local_offer, color: AppColors.orange),
            label: 'Promos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: AppColors.orange),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}