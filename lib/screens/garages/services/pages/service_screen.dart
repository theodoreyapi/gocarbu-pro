import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../../../garage.dart';
import '../../../../widgets/garagebar.dart';

class GarageServicesScreen extends StatefulWidget {
  const GarageServicesScreen({super.key});

  @override
  State<GarageServicesScreen> createState() => _GarageServicesScreenState();
}

class _GarageServicesScreenState extends State<GarageServicesScreen> {
  final Map<String, bool> _actif = {
    'Vidange': true,
    'Freins': true,
    'Pneus': true,
    'Climatisation': true,
    'Électricité': true,
    'Diagnostic': false,
  };
  final Map<String, (IconData, Color)> _icons = {
    'Vidange': (Icons.water_drop, const Color(0xFFFF6B35)),
    'Freins': (Icons.circle_outlined, AppColors.red),
    'Pneus': (Icons.circle_rounded, AppColors.muted),
    'Climatisation': (Icons.ac_unit, AppColors.blue),
    'Électricité': (Icons.bolt, AppColors.yellow),
    'Diagnostic': (Icons.monitor_heart_outlined, AppColors.purple),
  };
  final Map<String, (Color, Color)> _colors = {
    'Vidange': (const Color(0xFFFFF0E8), const Color(0xFFFF6B35)),
    'Freins': (const Color(0xFFFEE2E2), AppColors.red),
    'Pneus': (const Color(0xFFF0F0F0), AppColors.muted),
    'Climatisation': (const Color(0xFFDBEAFE), AppColors.blue),
    'Électricité': (const Color(0xFFFEF3C7), AppColors.yellow),
    'Diagnostic': (AppColors.purpleL, AppColors.purple),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GarageAppBar(
        title: 'Services & Tarifs',
        subtitle: 'Gérez vos prestations',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () => gToast(context, 'Nouveau service'),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tip
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.purpleL,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.purple.withValues(alpha: .2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.purple, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Maintenez vos services et tarifs à jour pour apparaître '
                    'dans plus de recherches. Les tarifs non définis '
                    'réduisent les clics.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.purple,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Tarif de départ
          gCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: const [
                    Icon(Icons.local_offer, color: AppColors.purple, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Tarif d\'entrée affiché',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Affiché aux utilisateurs',
                        style: TextStyle(fontSize: 10, color: AppColors.muted),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '5 000',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          color: AppColors.purple,
                        ),
                      ),
                      Text(
                        'FCFA — À partir de',
                        style: TextStyle(fontSize: 13, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                gTextField(
                  hint: 'Nouveau tarif de départ',
                  initialValue: '5000',
                  type: TextInputType.number,
                ),
                SizedBox(height: 12),
                purpleBtn(
                  'Mettre à jour',
                  onTap: () => gToast(context, 'Tarif mis à jour !'),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),

          // Services
          gCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      const Icon(Icons.build, color: AppColors.green, size: 18),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Mes services',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => gToast(context, 'Nouveau service'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.purple,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.add, color: Colors.white, size: 13),
                              SizedBox(width: 4),
                              Text(
                                'Ajouter',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                ..._actif.keys.map((service) {
                  final ic = _icons[service]!;
                  final cl = _colors[service]!;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: cl.$1,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(ic.$1, color: cl.$2, size: 16),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        service,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        _serviceDesc(service),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Switch(
                                  value: _actif[service]!,
                                  onChanged: (v) =>
                                      setState(() => _actif[service] = v),
                                  activeThumbColor: AppColors.purple,
                                ),
                              ],
                            ),
                            if (_actif[service]!) ...[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Prix min',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: AppColors.muted,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        gTextField(
                                          hint: '15000',
                                          initialValue: _minPrice(service),
                                          type: TextInputType.number,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'Prix max',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: AppColors.muted,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        gTextField(
                                          hint: '35000',
                                          initialValue: _maxPrice(service),
                                          type: TextInputType.number,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Durée (min)',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: AppColors.muted,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        gTextField(
                                          hint: '30',
                                          initialValue: _duration(service),
                                          type: TextInputType.number,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (service != _actif.keys.last) const Divider(height: 1),
                    ],
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 16),
          purpleBtn(
            'Sauvegarder tout',
            icon: Icons.save,
            onTap: () => gToast(context, 'Tous les tarifs mis à jour !'),
          ),
        ],
      ),
    );
  }

  String _serviceDesc(String s) =>
      {
        'Vidange': 'Huile moteur + filtre',
        'Freins': 'Plaquettes, disques, tambours',
        'Pneus': 'Montage, équilibrage, géométrie',
        'Climatisation': 'Recharge, filtre habitacle',
        'Électricité': 'Batterie, alternateur, démarrage',
        'Diagnostic': 'Lecture codes erreur OBD',
      }[s] ??
      '';

  String _minPrice(String s) =>
      {
        'Vidange': '15000',
        'Freins': '25000',
        'Pneus': '30000',
        'Climatisation': '20000',
        'Électricité': '10000',
        'Diagnostic': '5000',
      }[s] ??
      '5000';

  String _maxPrice(String s) =>
      {
        'Vidange': '35000',
        'Freins': '80000',
        'Pneus': '120000',
        'Climatisation': '50000',
        'Électricité': '60000',
        'Diagnostic': '15000',
      }[s] ??
      '50000';

  String _duration(String s) =>
      {
        'Vidange': '30',
        'Freins': '60',
        'Pneus': '45',
        'Climatisation': '60',
        'Électricité': '90',
        'Diagnostic': '30',
      }[s] ??
      '60';
}
