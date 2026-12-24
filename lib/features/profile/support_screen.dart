import 'package:flutter/material.dart';
import 'package:babycare/app/theme/app_colors.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  static const _faqs = [
    _Faq('How do I track my order?', 'You can track your order from the Orders section in your profile.'),
    _Faq('What is the return policy?', 'We accept returns within 7 days of delivery for unused items in original packaging.'),
    _Faq('How long does delivery take?', 'Standard delivery takes 3-5 business days. Express delivery is 1-2 days.'),
    _Faq('What payment methods are accepted?', 'We accept JazzCash, Easypaisa, and major credit/debit cards.'),
    _Faq('Can I change my order after placing it?', 'Orders can be modified within 1 hour of placement. Contact support immediately.'),
    _Faq('Is my payment information secure?', 'Yes, all transactions are encrypted and we never store your card details.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Help & Support', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(child: _ContactCard(icon: Icons.chat_bubble_outline, label: 'Live Chat',
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon'), backgroundColor: AppColors.primary)))),
              const SizedBox(width: 12),
              Expanded(child: _ContactCard(icon: Icons.email_outlined, label: 'Email',
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon'), backgroundColor: AppColors.primary)))),
            ],
          ),
          const SizedBox(height: 28),
          const Text('Frequently Asked Questions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 14),
          ...(_faqs.map((faq) => _FaqTile(faq: faq))),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _Faq {
  final String question;
  final String answer;
  const _Faq(this.question, this.answer);
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ContactCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Container(
              width: 44, height: 44,
              decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(height: 10),
            Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
          ],
        ),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final _Faq faq;
  const _FaqTile({required this.faq});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        title: Text(faq.question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
        iconColor: AppColors.primary,
        collapsedIconColor: AppColors.secondaryText,
        children: [
          Text(faq.answer, style: const TextStyle(fontSize: 13, color: AppColors.secondaryText, height: 1.6)),
        ],
      ),
    );
  }
}
