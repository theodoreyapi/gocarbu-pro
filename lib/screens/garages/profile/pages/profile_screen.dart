import 'package:flutter/material.dart';
import 'package:gocarbupro/screens/stations/auth/auth.dart';
import 'package:gocarbupro/themes/theme.dart';

import '../../../../garage.dart';
import '../../../../widgets/garagebar.dart';

class GarageProfileScreen extends StatefulWidget {
  const GarageProfileScreen({super.key});

  @override
  State<GarageProfileScreen> createState() => _GarageProfileScreenState();
}

class _GarageProfileScreenState extends State<GarageProfileScreen> {
  bool _certifie = true,
      _diplome = true,
      _pretVehicule = false,
      _mobileMoney = true,
      _devisGratuit = true;
  bool _samedi = true, _rdvEnLigne = true;
  final _marques = ['Toyota', 'Peugeot', 'Renault', 'Hyundai', 'Honda', 'Kia'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GarageAppBar(
        title: 'Profil & Fiche',
        subtitle: 'Modifiez votre fiche publique',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () => gToast(context, 'Fiche mise à jour !'),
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
                colors: [AppColors.navyGarage, Color(0xFF6D28D9)],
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
                          colors: [AppColors.purpleD, AppColors.purple],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.build_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Garage Express Cocody',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Multi-services • Plan Premium',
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
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.purpleD, AppColors.purple],
                        ),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Row(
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
                    _gPlanStat('30', 'Jours restants'),
                    const SizedBox(width: 10),
                    _gPlanStat('18 Avr', 'Expiration'),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => gToast(context, 'Renouvellement initié'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.purple.withValues(alpha: .3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Column(
                            children: [
                              Icon(
                                Icons.autorenew,
                                color: Color(0xFFA78BFA),
                                size: 18,
                              ),
                              Text(
                                'Renouveler',
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Color(0xFFA78BFA),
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
          _proSection('Informations générales', Icons.store, AppColors.purple, [
            _gFormField('Nom du garage *', 'Garage Express Cocody'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: 'Multi-services',
              decoration: InputDecoration(
                labelText: 'Type de service',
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
                'Multi-services',
                'Mécanique générale',
                'Carrosserie',
                'Électricité auto',
                'Centre Vidange',
                'Lavage auto',
              ].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (_) {},
            ),
            const SizedBox(height: 12),
            gTextField(
              hint: 'Description de votre garage...',
              initialValue:
                  'Garage multi-services certifié avec techniciens qualifiés.',
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            _gFormField(
              'Adresse complète *',
              'Angré 8e tranche, Cocody, Abidjan',
            ),
          ]),
          const SizedBox(height: 12),

          // Contact & Horaires
          _proSection('Contact & Horaires', Icons.phone, AppColors.green, [
            _gFormField('Téléphone', '+225 07 07 07 07 07'),
            const SizedBox(height: 12),
            _gFormField('WhatsApp (optionnel)', '+225 07 07 07 07 07'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _gFormField('Ouverture', '08:00')),
                const SizedBox(width: 12),
                Expanded(child: _gFormField('Fermeture', '18:00')),
              ],
            ),
            const SizedBox(height: 12),
            _gSvcToggle(
              'Ouvert le samedi',
              _samedi,
              (v) => setState(() => _samedi = v),
            ),
            const SizedBox(height: 8),
            _gSvcToggle(
              'Accepte les RDV en ligne',
              _rdvEnLigne,
              (v) => setState(() => _rdvEnLigne = v),
            ),
          ]),
          const SizedBox(height: 12),

          // Certifications
          _proSection('Certifications & Labels', Icons.verified, AppColors.yellow, [
            _gSvcToggle(
              '🏅 Garage certifié AutoPlatform',
              _certifie,
              (v) => setState(() => _certifie = v),
            ),
            const SizedBox(height: 8),
            _gSvcToggle(
              '🔧 Techniciens diplômés',
              _diplome,
              (v) => setState(() => _diplome = v),
            ),
            const SizedBox(height: 8),
            _gSvcToggle(
              '🚗 Véhicule de prêt disponible',
              _pretVehicule,
              (v) => setState(() => _pretVehicule = v),
            ),
            const SizedBox(height: 8),
            _gSvcToggle(
              '💳 Paiement Mobile Money',
              _mobileMoney,
              (v) => setState(() => _mobileMoney = v),
            ),
            const SizedBox(height: 8),
            _gSvcToggle(
              '📋 Devis gratuit',
              _devisGratuit,
              (v) => setState(() => _devisGratuit = v),
            ),
          ]),
          const SizedBox(height: 12),

          // Marques
          gCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.directions_car, color: AppColors.blue, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Marques maîtrisées',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      'Éditer',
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
                  children: [
                    ..._marques.map(
                      (m) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.bg,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          m,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => gToast(context, 'Ajout marque...'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.purpleL,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.purple,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: const Text(
                          '+ Ajouter',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.purple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Compte
          gCard(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Row(
                    children: [
                      Icon(Icons.person, color: AppColors.purple, size: 18),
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
                _gAccountItem(
                  Icons.lock_outline,
                  AppColors.purpleL,
                  AppColors.purple,
                  'Changer le mot de passe',
                  '',
                  () => gToast(context, 'Modification...'),
                ),
                _gAccountItem(
                  Icons.link,
                  AppColors.bg,
                  AppColors.muted,
                  'Partager ma fiche',
                  'autoplatform.ci/garage/express-cocody',
                  () => gToast(context, 'Lien copié !'),
                ),
                _gAccountItem(
                  Icons.logout,
                  const Color(0xFFFEE2E2),
                  AppColors.red,
                  'Déconnexion',
                  '',
                  () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StationLoginScreen(),
                    ),
                    (_) => false,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          purpleBtn(
            'Sauvegarder les modifications',
            icon: Icons.save,
            onTap: () => gToast(context, 'Fiche mise à jour !'),
          ),
        ],
      ),
    );
  }

  Widget _gPlanStat(String v, String l) => Expanded(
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
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Text(
            l,
            style: TextStyle(fontSize: 9, color: Color(0x66FFFFFF)),
          ),
        ],
      ),
    ),
  );

  Widget _proSection(
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) => gCard(
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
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
          child: Column(children: children),
        ),
      ],
    ),
  );

  Widget _gFormField(String label, String val) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 5),
      gTextField(initialValue: val),
    ],
  );

  Widget _gSvcToggle(String label, bool val, ValueChanged<bool> cb) =>
      Container(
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
            Switch(value: val, onChanged: cb, activeThumbColor: AppColors.purple),
          ],
        ),
      );

  Widget _gAccountItem(
    IconData icon,
    Color bg,
    Color color,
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
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                    ),
                  ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFFBBBBBB), size: 18),
        ],
      ),
    ),
  );
}
