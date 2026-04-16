
import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../../../stations.dart';
import '../../../../widgets/probar.dart';

class StationFuelPricesScreen extends StatefulWidget {
  const StationFuelPricesScreen({super.key});

  @override
  State<StationFuelPricesScreen> createState() =>
      _StationFuelPricesScreenState();
}

class _StationFuelPricesScreenState extends State<StationFuelPricesScreen> {
  bool _essenceAvail = true, _gasoilAvail = true, _gplAvail = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProAppBar(
        title: 'Prix carburant',
        subtitle: 'Total Énergies Cocody',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () => toast(context, 'Historique des prix'),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.history, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Info tip
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.orangeL,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.orange.withValues(alpha: .3)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.orange, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Mettez vos prix à jour régulièrement pour rester en tête des résultats.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.orange,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),

          _fuelCard(
            context,
            'Essence sans plomb',
            AppColors.blue,
            695,
            _essenceAvail,
                (v) => setState(() => _essenceAvail = v),
          ),
          const SizedBox(height: 12),
          _fuelCard(
            context,
            'Gasoil',
            AppColors.green,
            615,
            _gasoilAvail,
                (v) => setState(() => _gasoilAvail = v),
          ),
          const SizedBox(height: 12),
          _fuelCard(
            context,
            'GPL / Sans plomb 98',
            AppColors.yellow,
            null,
            _gplAvail,
                (v) => setState(() => _gplAvail = v),
          ),
          const SizedBox(height: 14),

          orangeBtn(
            'Tout mettre à jour d\'un coup',
            icon: Icons.refresh,
            onTap: () => toast(context, 'Tous les prix mis à jour !'),
          ),
          const SizedBox(height: 20),

          // Historique
          proCard(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(Icons.history, color: AppColors.blue, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Historique des prix',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                _histItem(
                  Icons.arrow_upward,
                  const Color(0xFFEFF6FF),
                  AppColors.blue,
                  'Essence : 680 → 695 FCFA/L',
                  '16 Mar 2024 • +15 FCFA',
                ),
                _histItem(
                  Icons.arrow_downward,
                  const Color(0xFFF0FDF4),
                  AppColors.green,
                  'Gasoil : 625 → 615 FCFA/L',
                  '10 Mar 2024 • -10 FCFA',
                ),
                _histItem(
                  Icons.remove,
                  AppColors.orangeL,
                  AppColors.orange,
                  'Essence : 695 → 680 FCFA/L',
                  '28 Fév 2024 • -15 FCFA',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fuelCard(
      BuildContext ctx,
      String name,
      Color color,
      int? price,
      bool avail,
      ValueChanged<bool> onToggle,
      ) => proCard(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            badge(
              avail ? 'Disponible' : 'Non configuré',
              avail ? const Color(0xFFD1FAE5) : AppColors.bg,
              avail ? AppColors.green : AppColors.muted,
            ),
          ],
        ),
        if (price != null) ...[
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Text(
                  'Prix actuel',
                  style: TextStyle(fontSize: 10, color: AppColors.muted),
                ),
                const SizedBox(height: 4),
                Text(
                  '$price',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: color,
                  ),
                ),
                const Text(
                  'FCFA / litre',
                  style: TextStyle(fontSize: 13, color: AppColors.muted),
                ),
                const Text(
                  'Mis à jour il y a 2 jours',
                  style: TextStyle(fontSize: 10, color: Color(0xFFBBBBBB)),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        TextFormField(
          keyboardType: TextInputType.number,
          initialValue: price?.toString(),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          decoration: InputDecoration(
            labelText: 'Nouveau prix (FCFA/L)',
            filled: true,
            fillColor: AppColors.bg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 12),
        proToggle('Disponible en ce moment', avail, onToggle),
        const SizedBox(height: 12),
        orangeBtn(
          price != null ? 'Mettre à jour' : 'Ajouter',
          icon: price != null ? Icons.check : Icons.add,
          onTap: () => toast(ctx, 'Prix mis à jour !'),
        ),
      ],
    ),
  );

  Widget _histItem(
      IconData icon,
      Color iconBg,
      Color iconColor,
      String title,
      String sub,
      ) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            Text(sub, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ],
        ),
      ],
    ),
  );
}