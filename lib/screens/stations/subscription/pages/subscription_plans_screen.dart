import 'package:flutter/material.dart';
import 'package:gocarbupro/models/subscription_plan_model.dart';
import 'package:gocarbupro/services/subscription_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:gocarbupro/widgets/probar.dart';
import 'package:sizer/sizer.dart';
import '../../../../stations.dart';

class SubscriptionPlansScreen extends StatefulWidget {
  final String target; // 'station' or 'garage'
  const SubscriptionPlansScreen({super.key, this.target = 'station'});

  @override
  State<SubscriptionPlansScreen> createState() => _SubscriptionPlansScreenState();
}

class _SubscriptionPlansScreenState extends State<SubscriptionPlansScreen> {
  bool _loading = true;
  List<SubscriptionPlan> _plans = [];
  String _selectedCycle = 'mensuel';

  @override
  void initState() {
    super.initState();
    _fetchPlans();
  }

  Future<void> _fetchPlans() async {
    setState(() => _loading = true);
    final res = await SubscriptionService.getPlans();
    if (res != null) {
      _plans = widget.target == 'station' ? res.data.stations : res.data.garages;
    }
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.target == 'station' ? AppColors.orange : AppColors.purple;

    return Scaffold(
      appBar: ProAppBar(
        title: 'Abonnements',
        subtitle: 'Choisissez la formule adaptée',
        showBack: true,
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: primaryColor))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Cycle Switcher
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: ['mensuel', 'trimestriel', 'annuel'].map((cycle) {
                        final sel = _selectedCycle == cycle;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedCycle = cycle),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: sel ? primaryColor : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                cycle.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: sel ? Colors.white : AppColors.muted,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Plans List
                  ..._plans.map((plan) => _buildPlanCard(plan, primaryColor)).toList(),
                ],
              ),
            ),
    );
  }

  Widget _buildPlanCard(SubscriptionPlan plan, Color primaryColor) {
    final price = plan.prices?[_selectedCycle];
    final isFree = plan.prices == null;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: plan.plan.contains('premium') ? primaryColor.withValues(alpha: .05) : Colors.transparent,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan.label,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isFree ? 'Accès standard gratuit' : 'Services professionnels',
                      style: const TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                  ],
                ),
                if (plan.plan.contains('premium'))
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'RECOMMANDÉ',
                      style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800),
                    ),
                  ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Price
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      isFree ? '0' : '$price',
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        '${plan.currency} / ${_selectedCycle == 'mensuel' ? 'mois' : _selectedCycle == 'trimestriel' ? 'trimestre' : 'an'}',
                        style: const TextStyle(fontSize: 14, color: AppColors.muted, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Features
                ...plan.features.map((f) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: primaryColor, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          f,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                )).toList(),

                const SizedBox(height: 24),

                // CTA
                orangeBtn(
                  isFree ? 'Utiliser Gratuitement' : 'Choisir ce plan',
                  onTap: () => toast(context, 'Souscription à ${plan.label}'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
