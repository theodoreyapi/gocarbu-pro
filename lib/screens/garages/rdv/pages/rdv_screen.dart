import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../../../garage.dart';
import '../../../../widgets/garagebar.dart';

class GarageAppointmentsScreen extends StatefulWidget {
  const GarageAppointmentsScreen({super.key});

  @override
  State<GarageAppointmentsScreen> createState() =>
      _GarageAppointmentsScreenState();
}

class _GarageAppointmentsScreenState extends State<GarageAppointmentsScreen> {
  int _selectedDay = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GarageAppBar(
        title: 'Rendez-vous',
        subtitle: 'Gérez votre agenda',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () {},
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
          // KPIs
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.3,
            children: [
              gKpiCard(
                Icons.today_outlined,
                AppColors.purpleL,
                AppColors.purple,
                '4',
                'Aujourd\'hui',
              ),
              gKpiCard(
                Icons.calendar_month_outlined,
                const Color(0xFFD1FAE5),
                AppColors.green,
                '17',
                'Cette semaine',
              ),
              gKpiCard(
                Icons.pending_outlined,
                const Color(0xFFFEF3C7),
                AppColors.yellow,
                '2',
                'En attente',
              ),
              gKpiCard(
                Icons.check_circle_outline,
                const Color(0xFFDBEAFE),
                AppColors.blue,
                '89',
                'Ce mois',
              ),
            ],
          ),
          SizedBox(height: 16),

          // Sélecteur de semaine
          gCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => gToast(context, 'Semaine précédente'),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.bg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.chevron_left, size: 20),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Semaine du 18 mars 2024',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => gToast(context, 'Semaine suivante'),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.bg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.chevron_right, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  child: Row(
                    children: List.generate(7, (i) {
                      final days = [
                        'Lun',
                        'Mar',
                        'Mer',
                        'Jeu',
                        'Ven',
                        'Sam',
                        'Dim',
                      ];
                      final nums = [18, 19, 20, 21, 22, 23, 24];
                      final hasDot = [
                        false,
                        true,
                        true,
                        false,
                        true,
                        true,
                        false,
                      ];
                      final sel = _selectedDay == i;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedDay = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: sel
                                  ? AppColors.purple
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  days[i],
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: sel
                                        ? Colors.white.withValues(alpha: .7)
                                        : AppColors.muted,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${nums[i]}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: sel ? Colors.white : Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: hasDot[i]
                                        ? (sel
                                              ? Colors.white
                                              : AppColors.purple)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // RDV du jour
          gCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      const Icon(Icons.list, color: AppColors.purple, size: 18),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Mercredi 20 mars — 4 RDV',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.purple,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    children: [
                      _fullRdvCard(
                        context,
                        '08:30',
                        'Kouassi Aya',
                        'Toyota Corolla 2019',
                        'Vidange + filtre',
                        'En cours',
                        AppColors.yellow,
                        const Color(0xFFFFFBF0),
                        true,
                      ),
                      const SizedBox(height: 10),
                      _fullRdvCard(
                        context,
                        '10:00',
                        'Bamba Koné',
                        'Peugeot 308 2018',
                        'Diagnostic freins',
                        'Confirmé',
                        AppColors.blue,
                        Colors.white,
                        false,
                      ),
                      const SizedBox(height: 10),
                      _fullRdvCard(
                        context,
                        '14:00',
                        'N\'Guessan Ahou',
                        'Honda CR-V 2021',
                        'Pneus x2',
                        'Confirmé',
                        AppColors.blue,
                        Colors.white,
                        false,
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.border,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Column(
                            children: [
                              Icon(Icons.add, color: AppColors.muted, size: 20),
                              SizedBox(height: 4),
                              Text(
                                '16:30 — Ajouter un rendez-vous',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),

          // En attente
          gCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.pending,
                        color: AppColors.yellow,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'En attente de confirmation',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      gBadge('2', const Color(0xFFFEF3C7), AppColors.yellow),
                    ],
                  ),
                ),
                const Divider(height: 16),
                _pendingItem(
                  context,
                  'Mariam Coulibaly',
                  'Climatisation — Sam 23 mars à 10:00',
                ),
                _pendingItem(
                  context,
                  'Kofi Mensah',
                  'Remplacement batterie — Sam 23 mars à 14:00',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fullRdvCard(
    BuildContext ctx,
    String time,
    String client,
    String car,
    String service,
    String status,
    Color sColor,
    Color bg,
    bool showActions,
  ) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: sColor.withValues(alpha: .25), width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              time,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        client,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      gBadge(status, sColor.withValues(alpha: .12), sColor),
                    ],
                  ),
                  Text(
                    car,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 42, top: 4),
          child: Text(
            service,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.purple,
            ),
          ),
        ),
        if (showActions) ...[
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 42),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => gToast(ctx, 'Appel en cours...'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.purpleL,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'Appeler',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.purple,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => gToast(ctx, 'RDV terminé !'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD1FAE5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'Terminer',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.green,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    ),
  );

  Widget _pendingItem(BuildContext ctx, String name, String sub) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF3C7),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(Icons.person, color: AppColors.yellow, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(sub, style: TextStyle(fontSize: 11, color: AppColors.muted)),
            ],
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () => gToast(ctx, 'RDV confirmé !'),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFD1FAE5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.check,
                  color: AppColors.green,
                  size: 16,
                ),
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: () => gToast(ctx, 'RDV refusé', success: false),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.close, color: AppColors.red, size: 16),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
