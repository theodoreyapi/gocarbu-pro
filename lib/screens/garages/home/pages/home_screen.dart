import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:sizer/sizer.dart';
import 'package:sizer/sizer.dart';

import '../../../../garage.dart';
import '../../../../widgets/garagebar.dart';

class GarageDashboard extends StatelessWidget {
  const GarageDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GarageAppBar(
        title: 'Garage Express Cocody',
        subtitle: '🔧 Multi-services • Plan Premium',
        actions: [
          Stack(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.purple, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .25),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'GE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
        bottomChips: [
          gChip('Ouvert', dotColor: Color(0xFF4ADE80)),
          gChip('✓ Certifié'),
          gChip('08:00 – 18:00'),
          gChip('📅 4 RDV aujourd\'hui'),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Ce mois — Mars 2024',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1,
            children: [
              gKpiCard(
                Icons.visibility_outlined,
                AppColors.purpleL,
                AppColors.purple,
                '3 182',
                'Vues de profil',
                change: '+22%',
              ),
              gKpiCard(
                Icons.calendar_month_outlined,
                const Color(0xFFD1FAE5),
                AppColors.green,
                '89',
                'Rendez-vous',
                change: '+15%',
              ),
              gKpiCard(
                Icons.phone_outlined,
                const Color(0xFFDBEAFE),
                AppColors.blue,
                '247',
                'Appels reçus',
                change: '+18%',
              ),
              gKpiCard(
                Icons.star_outlined,
                const Color(0xFFFEF3C7),
                AppColors.yellow,
                '4.7',
                'Note moyenne',
                change: '+0.1',
              ),
            ],
          ),
          const SizedBox(height: 16),

          // RDV du jour
          gCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        color: AppColors.purple,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'RDV d\'aujourd\'hui',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showAddRdvSheet(context),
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
                              Icon(Icons.add, color: Colors.white, size: 14),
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    children: [
                      _rdvSlot(
                        '08:30',
                        'Kouassi Aya — Toyota Corolla',
                        'Vidange + filtre à air',
                        'En cours',
                        AppColors.yellow,
                        const Color(0xFFFFFBF0),
                      ),
                      const SizedBox(height: 8),
                      _rdvSlot(
                        '10:00',
                        'Bamba Koné — Peugeot 308',
                        'Diagnostic freins',
                        'Confirmé',
                        AppColors.blue,
                        const Color(0xFFEFF6FF),
                      ),
                      const SizedBox(height: 8),
                      _rdvSlot(
                        '14:00',
                        'N\'Guessan Ahou — Honda CR-V',
                        'Remplacement pneus x2',
                        'Confirmé',
                        AppColors.blue,
                        const Color(0xFFEFF6FF),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Services actifs
          gCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.green,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Services actifs',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      'Gérer',
                      style: TextStyle(
                        color: AppColors.purple,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      [
                            'Vidange',
                            'Freins',
                            'Pneus',
                            'Climatisation',
                            'Électricité',
                            'Diagnostic',
                          ]
                          .map(
                            (s) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.purpleL,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                s,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.purple,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.purpleL,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AppColors.purple,
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Tarif de départ affiché : ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.purple,
                        ),
                      ),
                      Text(
                        'À partir de 5 000 FCFA',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Promo active
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6D28D9), AppColors.purple],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.local_offer,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Promotion active',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .25),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text(
                        'En cours',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Vidange offerte pour tout entretien complet',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  '634 utilisateurs notifiés',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .7),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            gToast(context, 'Désactivée', success: false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: .3),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Désactiver',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => gToast(context, 'Modification...'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Modifier',
                            style: TextStyle(
                              color: AppColors.purple,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Avis récents
          gCard(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: AppColors.yellow, size: 18),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Avis récents',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        'Tout voir',
                        style: TextStyle(
                          color: AppColors.purple,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                _gReviewItem(
                  'JP',
                  'Jean-Pierre M.',
                  5,
                  'Excellent garage, travail soigné et honnête !',
                  'il y a 1 jour',
                  const [AppColors.purple, Color(0xFFA78BFA)],
                ),
                _gReviewItem(
                  'AS',
                  'Aminata S.',
                  4,
                  'Très bon diagnostic. Prix raisonnable.',
                  'il y a 3 jours',
                  const [AppColors.green, Color(0xFF059669)],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }

  Widget _rdvSlot(
    String time,
    String client,
    String service,
    String status,
    Color statusColor,
    Color bg,
  ) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: statusColor.withValues(alpha: .3), width: 1.5),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 46,
          child: Text(
            time,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                client,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                service,
                style: TextStyle(
                  fontSize: 11,
                  color: statusColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        gBadge(status, statusColor.withValues(alpha: .12), statusColor),
      ],
    ),
  );

  Widget _gReviewItem(
    String initials,
    String name,
    int stars,
    String text,
    String time,
    List<Color> colors,
  ) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: colors),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '★' * stars + '☆' * (5 - stars),
          style: const TextStyle(color: AppColors.yellow, fontSize: 12),
        ),
        const SizedBox(height: 3),
        Text(
          '"$text"',
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.muted,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          time,
          style: const TextStyle(fontSize: 10, color: Color(0xFFBBBBBB)),
        ),
      ],
    ),
  );

  void _showAddRdvSheet(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.calendar_today, color: AppColors.purple),
                SizedBox(width: 8),
                Text(
                  'Nouveau rendez-vous',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Nom du client',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            gTextField(hint: 'Nom complet'),
            const SizedBox(height: 12),
            const Text(
              'Véhicule',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            gTextField(hint: 'Marque, Modèle, Immatriculation'),
            const SizedBox(height: 12),
            const Text(
              'Service',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: 'Vidange',
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.bg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
              items: [
                'Vidange',
                'Freins',
                'Pneus',
                'Climatisation',
                'Électricité',
                'Diagnostic',
                'Révision',
                'Autre',
              ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (_) {},
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Date',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      gTextField(hint: 'jj/mm/aaaa'),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Heure',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      gTextField(hint: '08:00'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.bg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'Annuler',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: purpleBtn(
                    'Confirmer',
                    onTap: () {
                      Navigator.pop(ctx);
                      gToast(ctx, 'RDV créé !');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
