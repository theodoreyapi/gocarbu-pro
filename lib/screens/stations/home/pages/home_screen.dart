import 'package:flutter/material.dart';

import '../../../../stations.dart';
import '../../../../themes/theme.dart';
import '../../../../widgets/probar.dart';

class StationDashboard extends StatefulWidget {
  const StationDashboard({super.key});

  @override
  State<StationDashboard> createState() => _StationDashboardState();
}

class _StationDashboardState extends State<StationDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProAppBar(
        title: 'Total Énergies Cocody',
        subtitle: '⛽ Station-service • Plan Premium',
        actions: [
          Stack(
            children: [
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                    size: 18,
                  ),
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
                    border: Border.all(color: AppColors.orange, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .25),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              'TE',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
        bottomChips: [
          chip('Ouvert', dotColor: Color(0xFF4ADE80)),
          chip('✓ Vérifié'),
          chip('06:00 – 22:00'),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // KPIs
          Text(
            'Ce mois — Mars 2024',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.muted,
            ),
          ),
          SizedBox(height: 10),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1,
            children: [
              kpiCard(
                Icons.visibility_outlined,
                AppColors.orangeL,
                AppColors.orange,
                '4 289',
                'Vues de profil',
                change: '+18%',
              ),
              kpiCard(
                Icons.phone_outlined,
                Color(0xFFD1FAE5),
                AppColors.green,
                '342',
                'Appels reçus',
                change: '+24%',
              ),
              kpiCard(
                Icons.route_outlined,
                const Color(0xFFDBEAFE),
                AppColors.blue,
                '1 247',
                'Itinéraires',
                change: '+31%',
              ),
              kpiCard(
                Icons.star_outlined,
                const Color(0xFFFEF3C7),
                AppColors.yellow,
                '4.6',
                'Note moyenne',
                change: '+0.2',
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Prix carburant
          proCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.local_gas_station,
                        color: AppColors.orange,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Prix carburant',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => toast(context, 'Modifier les prix'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.orange,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: Colors.white, size: 13),
                              SizedBox(width: 4),
                              Text(
                                'Modifier',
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
                Divider(height: 16),
                _fuelRow(
                  'Essence',
                  '695 F/L',
                  Color(0xFF3B82F6),
                  'Dispo',
                  true,
                ),
                _fuelRow('Gasoil', '615 F/L', AppColors.green, 'Dispo', true),
                _fuelRow('Sans plomb', '—', AppColors.muted, 'Indispo', false),
              ],
            ),
          ),
          SizedBox(height: 14),

          // Promo active
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.orange, Color(0xFFFF9A6C)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.local_offer,
                      color: Colors.white,
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Expanded(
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
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .25),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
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
                SizedBox(height: 8),
                Text(
                  'Lavage offert pour tout plein de 20L+',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
                SizedBox(height: 4),
                Text(
                  'Valide jusqu\'au 30 Avr 2024 • 847 notifiés',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .7),
                    fontSize: 11,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => toast(
                          context,
                          'Promotion désactivée',
                          success: false,
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: .3),
                            ),
                          ),
                          alignment: .center,
                          child: Text(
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
                    SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => toast(context, 'Modification...'),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: .center,
                          child: Text(
                            'Modifier',
                            style: TextStyle(
                              color: AppColors.orange,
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
          SizedBox(height: 14),

          // Avis récents
          proCard(
            child: Column(
              children: [
                Padding(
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
                          color: AppColors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 16),
                _reviewItem(
                  'KA',
                  'Kouassi Aya',
                  5,
                  'Excellent service, pompes bien entretenues !',
                  'il y a 2 jours',
                  [AppColors.orange, Color(0xFFFF9A6C)],
                ),
                _reviewItem(
                  'BK',
                  'Bamba Koné',
                  4,
                  'Prix corrects, bon accueil. Un peu d\'attente le week-end.',
                  'il y a 5 jours',
                  [AppColors.blue, Color(0xFF1D4ED8)],
                ),
              ],
            ),
          ),
          SizedBox(height: 14),
        ],
      ),
    );
  }

  Widget _fuelRow(
      String name,
      String price,
      Color priceColor,
      String status,
      bool available,
      ) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: priceColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              price,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: priceColor,
              ),
            ),
            Text(
              'Mis à jour il y a 2j',
              style: const TextStyle(fontSize: 9, color: AppColors.muted),
            ),
          ],
        ),
        const SizedBox(width: 10),
        badge(
          status,
          available ? const Color(0xFFD1FAE5) : const Color(0xFFF1F5F9),
          available ? AppColors.green : AppColors.muted,
        ),
      ],
    ),
  );

  Widget _reviewItem(
      String initials,
      String name,
      int stars,
      String text,
      String time,
      List<Color> avatarColors,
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
                gradient: LinearGradient(colors: avatarColors),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(width: 8),
            Text(
              name,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          '★' * stars + '☆' * (5 - stars),
          style: TextStyle(color: AppColors.yellow, fontSize: 12),
        ),
        SizedBox(height: 3),
        Text(
          '"$text"',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.muted,
            fontStyle: FontStyle.italic,
          ),
        ),
        SizedBox(height: 2),
        Text(
          time,
          style: TextStyle(fontSize: 10, color: Color(0xFFBBBBBB)),
        ),
      ],
    ),
  );
}