import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class _PayMethod {
  final IconData icon;
  final String name;
  final String subtitle;
  bool isDefault;
  _PayMethod({required this.icon, required this.name, required this.subtitle, required this.isDefault});
}

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  late List<_PayMethod> _methods;

  @override
  void initState() {
    super.initState();
    _methods = [
      _PayMethod(icon: Icons.account_balance_wallet, name: 'JazzCash', subtitle: 'Mobile wallet', isDefault: true),
      _PayMethod(icon: Icons.mobile_friendly, name: 'Easypaisa', subtitle: 'Mobile wallet', isDefault: false),
      _PayMethod(icon: Icons.credit_card, name: 'Visa Card', subtitle: 'Ending in •••• 4242', isDefault: false),
    ];
  }

  void _setDefault(int index) {
    setState(() {
      for (int i = 0; i < _methods.length; i++) {
        _methods[i].isDefault = i == index;
      }
    });
  }

  void _remove(int index) {
    setState(() => _methods.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF1A1D1F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Payment Methods', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Color(0xFF1A1D1F))),
      ),
      body: Column(
        children: [
          Expanded(
            child: _methods.isEmpty
                ? const Center(child: Text('No payment methods saved.', style: TextStyle(color: Color(0xFF8A929E))))
                : ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: _methods.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _MethodCard(
                      method: _methods[i],
                      onSetDefault: () => _setDefault(i),
                      onRemove: () => _remove(i),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Coming soon'), backgroundColor: Color(0xFF568BC6)),
                  );
                },
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Add Payment Method', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.surface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  final _PayMethod method;
  final VoidCallback onSetDefault;
  final VoidCallback onRemove;
  const _MethodCard({required this.method, required this.onSetDefault, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: method.isDefault ? AppColors.primary : const Color(0xFFE4E7EC)),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
            child: Icon(method.icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(method.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1D1F))),
                    if (method.isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
                        child: const Text('Default', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(method.subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF8A929E))),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Color(0xFF8A929E)),
            onSelected: (val) {
              if (val == 'default') onSetDefault();
              if (val == 'remove') onRemove();
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'default', child: Text('Set as default')),
              const PopupMenuItem(value: 'remove', child: Text('Remove')),
            ],
          ),
        ],
      ),
    );
  }
}

