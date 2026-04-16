import 'package:flutter/material.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../../../stations.dart';
import '../../../../widgets/probar.dart';

class StationStatsScreen extends StatefulWidget {
  const StationStatsScreen({super.key});

  @override
  State<StationStatsScreen> createState() => _StationStatsScreenState();
}

class _StationStatsScreenState extends State<StationStatsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProAppBar(
        title: 'Statistiques',
        subtitle: 'Analyse de performance',
        showBack: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Score
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.navy, Color(0xFF0F3460)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'SCORE DE VISIBILITÉ',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0x88FFFFFF),
                    letterSpacing: .8,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '87',
                  style: TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'sur 100 • Excellent 🏆',
                  style: TextStyle(fontSize: 12, color: Color(0x99FFFFFF)),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _scoreStat('4 289', 'Vues'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: .15),
                    ),
                    _scoreStat('342', 'Appels'),
                    Container(
                      width: 1,
                      height: 30,
                      color: Colors.white.withValues(alpha: .15),
                    ),
                    _scoreStat('1 247', 'Itin.'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Barres par jour
          proCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_view_week,
                      color: AppColors.yellow,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Vues par jour de semaine',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _barChart([45, 60, 70, 55, 90, 100, 85]),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim']
                      .map(
                        (d) => Text(
                          d,
                          style: const TextStyle(
                            fontSize: 9,
                            color: AppColors.muted,
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    '📈 Le vendredi et samedi sont vos jours de pointe',
                    style: TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Répartition
          proCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.pie_chart, color: AppColors.blue, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Répartition des actions',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _statBarRow('Vues profil', 58, AppColors.orange),
                _statBarRow('Itinéraires', 29, AppColors.blue),
                _statBarRow('Appels', 8, AppColors.green),
                _statBarRow('WhatsApp', 5, AppColors.yellow),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Avis
          proCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.yellow, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Avis clients',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Voir tout",
                        style: TextStyle(color: AppColors.orange),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Column(
                      children: [
                        const Text(
                          '4.6',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            color: AppColors.yellow,
                          ),
                        ),
                        const Text(
                          '★★★★★',
                          style: TextStyle(
                            color: AppColors.yellow,
                            fontSize: 14,
                          ),
                        ),
                        const Text(
                          '32 avis',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: [
                          _ratingBar('5 ⭐', 56, AppColors.yellow),
                          _ratingBar('4 ⭐', 31, AppColors.yellow),
                          _ratingBar('3 ⭐', 9, AppColors.yellow),
                          _ratingBar('≤2 ⭐', 3, AppColors.red),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Perf promo
          proCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.local_offer, color: AppColors.green, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Performance promo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lavage offert 20L+',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _miniStat('847', 'Notifiés', AppColors.orange),
                          _miniStat('234', 'Clics', AppColors.green),
                          _miniStat('27.6%', 'Taux clic', AppColors.blue),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreStat(String v, String l) => Column(
    children: [
      Text(
        v,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      Text(l, style: const TextStyle(fontSize: 10, color: Color(0x66FFFFFF))),
    ],
  );

  Widget _barChart(List<int> data) {
    final max = data.reduce((a, b) => a > b ? a : b).toDouble();
    return SizedBox(
      height: 90,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data
            .map(
              (v) => Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 80 * v / max,
                  decoration: BoxDecoration(
                    color: v >= 90
                        ? AppColors.orange
                        : AppColors.orange.withValues(alpha: .4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _statBarRow(String label, int pct, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(label, style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: pct / 100,
              backgroundColor: AppColors.bg,
              valueColor: AlwaysStoppedAnimation(color),
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$pct%',
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );

  Widget _ratingBar(String label, int pct, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        SizedBox(
          width: 40,
          child: Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.muted),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: pct / 100,
              backgroundColor: AppColors.bg,
              valueColor: AlwaysStoppedAnimation(color),
              minHeight: 5,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _miniStat(String v, String l, Color c) => Column(
    children: [
      Text(
        v,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: c),
      ),
      Text(l, style: const TextStyle(fontSize: 9, color: AppColors.muted)),
    ],
  );
}
