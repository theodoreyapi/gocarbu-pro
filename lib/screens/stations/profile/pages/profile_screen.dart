import 'package:flutter/material.dart';

import '../../../../stations.dart';
import '../../../../themes/theme.dart';
import '../../../../widgets/probar.dart';
import '../../auth/auth.dart';
import '../../subscription/subscription.dart';

class StationProfileScreen extends StatefulWidget {
  const StationProfileScreen({super.key});

  @override
  State<StationProfileScreen> createState() => _StationProfileScreenState();
}

class _StationProfileScreenState extends State<StationProfileScreen> {
  bool _lavage = true,
      _boutique = true,
      _atm = true,
      _gonflage = true,
      _toilettes = false,
      _resto = false,
      _horaire = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProAppBar(
        title: 'Profil & Fiche',
        subtitle: 'Modifiez votre fiche publique',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () => toast(context, 'Fiche mise à jour !'),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.save_outlined,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Plan
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.navy, Color(0xFF0F3460)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.orange, Color(0xFFFF9A6C)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.local_gas_station,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Total Énergies Cocody',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Station-service • Plan Premium',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0x99FFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.orange, Color(0xFFFF9A6C)],
                        ),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.workspace_premium,
                            color: Colors.white,
                            size: 11,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Premium',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _planStat('30', 'Jours restants'),
                    const SizedBox(width: 10),
                    _planStat('18 Avr', 'Expiration'),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPlansScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.orange.withValues(alpha: .2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Column(
                            children: [
                              Icon(
                                Icons.autorenew,
                                color: AppColors.orange,
                                size: 18,
                              ),
                              Text(
                                'Renouveler',
                                style: TextStyle(
                                  fontSize: 9,
                                  color: AppColors.orange,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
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

          // Infos générales
          proCard(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(Icons.store, color: AppColors.orange, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Informations générales',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      _formField(
                        'Nom de la station *',
                        'Total Énergies Cocody',
                      ),
                      const SizedBox(height: 12),
                      _formField(
                        'Adresse complète *',
                        'Boulevard Latrille, Cocody, Abidjan',
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Description",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      proTextField(
                        hint: 'Description de votre station...',
                        initialValue:
                            'Station bien équipée avec lavage auto, boutique 24h, ATM et gonflage gratuit.',
                        maxLines: 3,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Contact & Horaires
          proCard(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(Icons.phone, color: AppColors.green, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Contact & Horaires',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 16),
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    children: [
                      _formField('Téléphone', '+225 22 41 52 63'),
                      SizedBox(height: 12),
                      _formField('WhatsApp (optionnel)', '+225 07 41 52 63'),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(child: _formField('Ouverture', '06:00')),
                          SizedBox(width: 12),
                          Expanded(child: _formField('Fermeture', '22:00')),
                        ],
                      ),
                      SizedBox(height: 12),
                      _serviceToggle(
                        'Ouvert 24h/24',
                        _horaire,
                        (v) => setState(() => _horaire = v),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Services
          proCard(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: AppColors.blue,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Services disponibles',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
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
                      _serviceToggle(
                        '🚗 Lavage auto',
                        _lavage,
                        (v) => setState(() => _lavage = v),
                      ),
                      _serviceToggle(
                        '🏪 Boutique',
                        _boutique,
                        (v) => setState(() => _boutique = v),
                      ),
                      _serviceToggle(
                        '💳 ATM / Distributeur',
                        _atm,
                        (v) => setState(() => _atm = v),
                      ),
                      _serviceToggle(
                        '💨 Gonflage pneus',
                        _gonflage,
                        (v) => setState(() => _gonflage = v),
                      ),
                      _serviceToggle(
                        '🚻 Toilettes',
                        _toilettes,
                        (v) => setState(() => _toilettes = v),
                      ),
                      _serviceToggle(
                        '🍔 Restauration',
                        _resto,
                        (v) => setState(() => _resto = v),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Compte
          proCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: const [
                      Icon(Icons.person, color: Color(0xFF8B5CF6), size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Mon compte',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 16),
                _accountItem(
                  Icons.lock_outline,
                  const Color(0xFFEDE9FE),
                  const Color(0xFF8B5CF6),
                  'Changer le mot de passe',
                  '',
                  () => toast(context, 'Modification...'),
                ),
                _accountItem(
                  Icons.link,
                  AppColors.bg,
                  AppColors.muted,
                  'Partager ma fiche',
                  'autoplatform.ci/station/total-cocody',
                  () => toast(context, 'Lien copié !'),
                ),
                _accountItem(
                  Icons.logout,
                  const Color(0xFFFEE2E2),
                  AppColors.red,
                  'Déconnexion',
                  '',
                  () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => StationLoginScreen()),
                      (_) => false,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          orangeBtn(
            'Sauvegarder les modifications',
            icon: Icons.save,
            onTap: () => toast(context, 'Fiche mise à jour !'),
          ),
        ],
      ),
    );
  }

  Widget _planStat(String v, String l) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            v,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Text(
            l,
            style: const TextStyle(fontSize: 9, color: Color(0x66FFFFFF)),
          ),
        ],
      ),
    ),
  );

  Widget _formField(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 5),
      proTextField(initialValue: value),
    ],
  );

  Widget _serviceToggle(String label, bool val, ValueChanged<bool> cb) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.bg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Switch(value: val, onChanged: cb, activeThumbColor: AppColors.orange),
            ],
          ),
        ),
      );

  Widget _accountItem(
    IconData icon,
    Color iconBg,
    Color iconColor,
    String title,
    String sub,
    VoidCallback onTap,
  ) => GestureDetector(
    onTap: onTap,
    child: Padding(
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
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: icon == Icons.logout ? AppColors.red : Colors.black,
                  ),
                ),
                if (sub.isNotEmpty)
                  Text(
                    sub,
                    style: TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Color(0xFFBBBBBB), size: 18),
        ],
      ),
    ),
  );
}
