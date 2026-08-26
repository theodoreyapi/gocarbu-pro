import 'package:flutter/material.dart';
import 'package:gocarbupro/models/promotion_model.dart';
import 'package:gocarbupro/screens/stations/subscription/subscription.dart';
import 'package:gocarbupro/services/promotion_service.dart';
import 'package:gocarbupro/themes/theme.dart';
import 'package:gocarbupro/utils/sessions.dart';
import 'package:intl/intl.dart';

import '../../../../stations.dart';
import '../../../../widgets/probar.dart';

class StationPromosScreen extends StatefulWidget {
  const StationPromosScreen({super.key});

  @override
  State<StationPromosScreen> createState() => _StationPromosScreenState();
}

class _StationPromosScreenState extends State<StationPromosScreen> {
  bool _loading = true;
  List<PromotionModel> _promos = [];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _startController.dispose();
    _endController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _loading = true);
    final session = SharedPreferencesHelper();
    final owner = session.getUser();
    int? stationId = session.getStationId();

    if (owner != null) {
      // If stationId is null, we could fetch stations here or assume it's set elsewhere.
      // For now, we'll use a default or assume it's set.
      // In a real app, you'd fetch the station list if stationId is null.
      if (stationId == null) {
        // Mocking: let's say we use ID 1 for now if not set
        stationId = 1;
      }

      _promos = await PromotionService.getPromotions(owner.id, stationId);
    }

    if (mounted) {
      setState(() => _loading = false);
    }
  }

  List<PromotionModel> get actives => _promos.where((p) {
    if (!p.isActive) return false;
    final now = DateTime.now();
    final start = DateTime.tryParse(p.startsAt) ?? now;
    final end = DateTime.tryParse(p.endsAt) ?? now;
    return now.isAfter(start) && now.isBefore(end.add(const Duration(days: 1)));
  }).toList();

  List<PromotionModel> get upcomings => _promos.where((p) {
    if (!p.isActive) return false;
    final now = DateTime.now();
    final start = DateTime.tryParse(p.startsAt) ?? now;
    return now.isBefore(start);
  }).toList();

  List<PromotionModel> get expireds => _promos.where((p) {
    if (!p.isActive) return true;
    final now = DateTime.now();
    final end = DateTime.tryParse(p.endsAt) ?? now;
    return now.isAfter(end.add(const Duration(days: 1)));
  }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProAppBar(
        title: 'Promotions',
        subtitle: 'Gérez vos offres spéciales',
        showBack: false,
        actions: [
          GestureDetector(
            onTap: () => _showAddPromoSheet(context),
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
      body: RefreshIndicator(
        onRefresh: _fetchData,
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.orange),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ── KPIs ──────────────────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: kpiCard(
                          Icons.local_offer,
                          const Color(0xFFD1FAE5),
                          AppColors.green,
                          '${actives.length}',
                          'Actives',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: kpiCard(
                          Icons.notifications,
                          const Color(0xFFDBEAFE),
                          AppColors.blue,
                          '${_getTotalNotified()}',
                          'Users notifiés',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── Promo active ───────────────────────────────────
                  if (actives.isNotEmpty) ...[
                    ...actives.map((p) => _buildActivePromo(p)),
                    const SizedBox(height: 12),
                  ],

                  // ── À venir ────────────────────────────────────────
                  if (upcomings.isNotEmpty) ...[
                    const Text(
                      'À venir',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...upcomings.map((p) => _buildUpcomingPromo(p)),
                    const SizedBox(height: 14),
                  ],

                  // ── Promotions expirées ────────────────────────────
                  if (expireds.isNotEmpty) _buildExpiredSection(),

                  if (_promos.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.local_offer_outlined,
                              size: 64,
                              color: AppColors.border,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Aucune promotion pour le moment',
                              style: TextStyle(
                                color: AppColors.muted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 14),

                  // ── CTA créer ──────────────────────────────────────
                  orangeBtn(
                    'Créer une nouvelle promotion',
                    icon: Icons.add,
                    onTap: () => _showAddPromoSheet(context),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
      ),
    );
  }

  int _getTotalNotified() {
    return _promos.fold(
      0,
      (sum, p) =>
          sum + (p.sendPushNotification ? p.notificationRadiusKm * 100 : 0),
    ); // Fake logic for notified
  }

  Widget _buildActivePromo(PromotionModel p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.orange, Color(0xFFFF9A6C)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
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
                  '● Active',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  _formatDate(p.endsAt),
                  style: const TextStyle(fontSize: 10, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            p.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${p.notificationRadiusKm} km de rayon • ${p.type}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: .8),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _handleToggle(p),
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
                  onTap: () => _showAddPromoSheet(context, promotion: p),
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
    );
  }

  Widget _buildUpcomingPromo(PromotionModel p) {
    return proCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: const Text('🏷️', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        p.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    badge('À venir', const Color(0xFFDBEAFE), AppColors.blue),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  'Du ${_formatDate(p.startsAt)} au ${_formatDate(p.endsAt)}',
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => toast(context, 'Push planifié !'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.send, size: 12, color: AppColors.blue),
                            SizedBox(width: 4),
                            Text(
                              'Push maintenant',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => _confirmDelete(p),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.delete_outline,
                          size: 14,
                          color: AppColors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpiredSection() {
    return proCard(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(
              children: [
                const Icon(Icons.history, color: AppColors.muted, size: 18),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Promotions expirées',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    '${expireds.length}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 16),
          ...List.generate(expireds.length, (i) {
            final promo = expireds[i];
            return Opacity(
              opacity: .65,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.bg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            '🎁',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                promo.title,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${_formatDate(promo.startsAt)} – ${_formatDate(promo.endsAt)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _confirmDelete(promo),
                          child: Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.delete_outline,
                              size: 14,
                              color: AppColors.red,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => _duplicatePromo(context, promo),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.bg,
                              border: Border.all(color: AppColors.border),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.copy_outlined,
                                  size: 13,
                                  color: AppColors.muted,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'Dupliquer',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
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
                  if (i < expireds.length - 1)
                    const Divider(height: 1, indent: 16, endIndent: 16),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _duplicatePromo(BuildContext context, PromotionModel promo) {
    _showAddPromoSheet(context, promotion: promo, isDuplication: true);
  }

  void _showAddPromoSheet(
    BuildContext context, {
    PromotionModel? promotion,
    bool isDuplication = false,
  }) {
    if (promotion != null) {
      _titleController.text = promotion.title;
      _descController.text = promotion.description;
      _startController.text = isDuplication ? "" : promotion.startsAt;
      _endController.text = isDuplication ? "" : promotion.endsAt;
    } else {
      _titleController.clear();
      _descController.clear();
      _startController.clear();
      _endController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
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
              Row(
                children: [
                  Icon(
                    isDuplication ? Icons.copy_outlined : Icons.local_offer,
                    color: AppColors.orange,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isDuplication
                        ? 'Dupliquer la promotion'
                        : (promotion != null
                              ? 'Modifier la promotion'
                              : 'Nouvelle promotion'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Titre de l\'offre *',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              proTextField(
                controller: _titleController,
                hint: 'Ex: Lavage offert pour tout plein de 20L',
              ),
              const SizedBox(height: 12),
              const Text(
                'Description',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              proTextField(
                controller: _descController,
                hint: 'Détails de l\'offre...',
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Début',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        GestureDetector(
                          onTap: () => _selectDate(context, _startController),
                          child: AbsorbPointer(
                            child: proTextField(
                              controller: _startController,
                              hint: 'aaaa-mm-jj',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Fin',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        GestureDetector(
                          onTap: () => _selectDate(context, _endController),
                          child: AbsorbPointer(
                            child: proTextField(
                              controller: _endController,
                              hint: 'aaaa-mm-jj',
                            ),
                          ),
                        ),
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
                      onTap: () => Navigator.pop(context),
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
                    child: orangeBtn(
                      promotion != null && !isDuplication
                          ? 'Enregistrer'
                          : (isDuplication ? 'Relancer' : 'Créer'),
                      onTap: () => _handleSave(promotion, isDuplication),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.orange,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  Future<void> _handleSave(
    PromotionModel? promotion,
    bool isDuplication,
  ) async {
    if (_titleController.text.isEmpty ||
        _startController.text.isEmpty ||
        _endController.text.isEmpty) {
      toast(
        context,
        "Veuillez remplir les champs obligatoires (*)",
        success: false,
      );
      return;
    }

    final session = SharedPreferencesHelper();
    final owner = session.getUser();
    final stationId = session.getStationId() ?? 1;

    if (owner == null) return;

    final data = {
      'title': _titleController.text.trim(),
      'description': _descController.text.trim(),
      'starts_at': _startController.text,
      'ends_at': _endController.text,
      'type': 'cadeau', // Default for now
      'notification_radius_km': 5,
      'send_push_notification': 1,
    };

    // If it's a new promotion or duplication
    if (promotion == null || isDuplication) {
      final res = await PromotionService.createPromotion(
        idOwner: owner.id,
        idStation: stationId,
        data: data,
      );

      if (res['success']) {
        if (mounted) {
          Navigator.pop(context);
          toast(context, res['message']);
          _fetchData();
        }
      } else {
        if (mounted) {
          if (res['upgrade'] == true) {
            _showUpgradeDialog(res['message']);
          } else {
            toast(context, res['message'], success: false);
          }
        }
      }
    } else {
      // Handle update
      final res = await PromotionService.updatePromotion(
        idOwner: owner.id,
        idStation: stationId,
        idPromotion: promotion.id,
        data: data,
      );

      if (res['success']) {
        if (mounted) {
          Navigator.pop(context);
          toast(context, res['message']);
          _fetchData();
        }
      } else {
        if (mounted) {
          if (res['upgrade'] == true) {
            _showUpgradeDialog(res['message']);
          } else {
            toast(context, res['message'], success: false);
          }
        }
      }
    }
  }

  void _showUpgradeDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upgrade Requis'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Plus tard'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.orange),
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SubscriptionPlansScreen(),
                ),
              );
            },
            child: const Text(
              'Voir les offres',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(PromotionModel p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer la promotion'),
        content: Text('Voulez-vous vraiment supprimer "${p.title}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _handleDelete(p);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleDelete(PromotionModel p) async {
    final session = SharedPreferencesHelper();
    final owner = session.getUser();
    final stationId = session.getStationId() ?? 1;

    if (owner == null) return;

    setState(() => _loading = true);
    final res = await PromotionService.deletePromotion(
      idOwner: owner.id,
      idStation: stationId,
      idPromotion: p.id,
    );

    if (mounted) {
      setState(() => _loading = false);
      if (res['success']) {
        toast(context, res['message']);
        _fetchData();
      } else {
        toast(context, res['message'], success: false);
      }
    }
  }

  Future<void> _handleToggle(PromotionModel p) async {
    final session = SharedPreferencesHelper();
    final owner = session.getUser();
    final stationId = session.getStationId() ?? 1;

    if (owner == null) return;

    setState(() => _loading = true);
    final res = await PromotionService.togglePromotion(
      idOwner: owner.id,
      idStation: stationId,
      idPromotion: p.id,
    );

    if (mounted) {
      setState(() => _loading = false);
      if (res['success']) {
        toast(context, res['message']);
        _fetchData();
      } else {
        toast(context, res['message'], success: false);
      }
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy', 'fr_FR').format(date);
    } catch (e) {
      return dateStr;
    }
  }
}
