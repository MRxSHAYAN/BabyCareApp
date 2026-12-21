import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/features/home/screen/home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          // ── Hero ──────────────────────────────────
          Expanded(
            flex: 4,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/icons/logo.png',
                      width: 84,
                      height: 84,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(
                        'assets/icons/app_icon.png',
                        width: 84,
                        height: 84,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        fontFamily: 'Roboto',
                      ),
                      children: [
                        TextSpan(text: 'The',  style: TextStyle(color: Colors.white)),
                        TextSpan(text: 'Baby', style: TextStyle(color: AppColors.primaryLight)),
                        TextSpan(text: 'Hub',  style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Everything your little one needs',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.80),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Bottom sheet ──────────────────────────
          Expanded(
            flex: 8,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: TabBar(
                        controller: _tabs,
                        indicator: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: AppColors.surface,
                        unselectedLabelColor: AppColors.secondaryText,
                        labelStyle: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14),
                        dividerColor: Colors.transparent,
                        tabs: const [
                          Tab(text: 'Sign In'),
                          Tab(text: 'Register'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: TabBarView(
                      controller: _tabs,
                      children: [
                        _LoginForm(onSubmit: _goHome),
                        _RegisterForm(onSubmit: _goHome),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Sign In form ──────────────────────────────────────────────────────────────

class _LoginForm extends StatelessWidget {
  final VoidCallback onSubmit;
  const _LoginForm({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _InputField(hint: 'Email address', icon: Icons.email_outlined),
          const SizedBox(height: 14),
          const _InputField(
              hint: 'Password', icon: Icons.lock_outline, obscure: true),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {},
              child: const Text(
                'Forgot password?',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _PrimaryButton(label: 'Sign In', onTap: onSubmit),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(child: Divider(color: AppColors.border)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text('or',
                    style: TextStyle(fontSize: 12, color: AppColors.hintText)),
              ),
              Expanded(child: Divider(color: AppColors.border)),
            ],
          ),
          const SizedBox(height: 18),
          _GoogleButton(onTap: onSubmit),
        ],
      ),
    );
  }
}

// ── Register form — with OTP step ─────────────────────────────────────────────
// Step 1: user fills full name, phone, email, password, confirm password
//         and taps "Send OTP".
// Step 2: OTP input (6 boxes). "Verify & Create Account" calls onSubmit.
//
// The OTP is generated locally (Math.random) and shown in a SnackBar so
// the flow is fully testable without Firebase.
// When Firebase Auth is added: replace _sendOtp() with
// FirebaseAuth.instance.verifyPhoneNumber(...) and verify with
// PhoneAuthProvider.credential(verificationId, otp).

class _RegisterForm extends StatefulWidget {
  final VoidCallback onSubmit;
  const _RegisterForm({required this.onSubmit});

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm> {
  final _nameCtrl    = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _passCtrl    = TextEditingController();
  final _confirmCtrl = TextEditingController();

  // OTP step
  bool _otpSent  = false;
  String _sentOtp = '';
  final List<TextEditingController> _otpCtrl =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocus =
      List.generate(6, (_) => FocusNode());

  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    for (final c in _otpCtrl) { c.dispose(); }
    for (final f in _otpFocus) { f.dispose(); }
    super.dispose();
  }

  // Basic client-side validation before sending OTP.
  String? _validate() {
    if (_nameCtrl.text.trim().isEmpty) return 'Full name is required';
    final phone = _phoneCtrl.text.trim();
    if (phone.isEmpty) return 'Phone number is required';
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7 || digits.length > 15) return 'Enter a valid phone number';
    if (_emailCtrl.text.trim().isEmpty) return 'Email is required';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_emailCtrl.text.trim())) {
      return 'Enter a valid email address';
    }
    if (_passCtrl.text.length < 6) return 'Password must be at least 6 characters';
    if (_passCtrl.text != _confirmCtrl.text) return 'Passwords do not match';
    return null;
  }

  void _sendOtp() {
    final err = _validate();
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        _snack(err, AppColors.error),
      );
      return;
    }

    // Generate a random 6-digit OTP.
    // Replace this block with Firebase phone verification when ready.
    final otp = (100000 + (DateTime.now().millisecondsSinceEpoch % 900000))
        .toString();
    _sentOtp = otp;

    setState(() => _otpSent = true);

    ScaffoldMessenger.of(context).showSnackBar(
      _snack('OTP sent to ${_phoneCtrl.text.trim()}  •  Demo code: $otp',
          AppColors.success),
    );
  }

  Future<void> _verifyOtp() async {
    final entered = _otpCtrl.map((c) => c.text).join();
    if (entered.length < 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(_snack('Enter all 6 digits', AppColors.error));
      return;
    }
    if (entered != _sentOtp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(_snack('Incorrect OTP. Please try again.', AppColors.error));
      for (final c in _otpCtrl) { c.clear(); }
      _otpFocus[0].requestFocus();
      return;
    }

    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loading = false);
    widget.onSubmit();
  }

  void _resendOtp() {
    for (final c in _otpCtrl) { c.clear(); }
    _sendOtp();
  }

  SnackBar _snack(String msg, Color color) => SnackBar(
        content: Text(msg, style: const TextStyle(fontSize: 13)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 4),
      );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, anim) =>
            FadeTransition(opacity: anim, child: child),
        child: _otpSent
            ? _buildOtpStep()
            : _buildDetailsStep(),
      ),
    );
  }

  // ── Step 1: account details ───────────────────────────────────────────────

  Widget _buildDetailsStep() {
    return Column(
      key: const ValueKey('details'),
      children: [
        _InputField(
          hint: 'Full name',
          icon: Icons.person_outline_rounded,
          controller: _nameCtrl,
        ),
        const SizedBox(height: 12),
        _InputField(
          hint: 'Phone number',
          icon: Icons.phone_outlined,
          controller: _phoneCtrl,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 12),
        _InputField(
          hint: 'Email address',
          icon: Icons.email_outlined,
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 12),
        _InputField(
          hint: 'Password',
          icon: Icons.lock_outline,
          controller: _passCtrl,
          obscure: true,
        ),
        const SizedBox(height: 12),
        _InputField(
          hint: 'Confirm password',
          icon: Icons.lock_outline,
          controller: _confirmCtrl,
          obscure: true,
        ),
        const SizedBox(height: 20),
        _PrimaryButton(label: 'Send OTP', onTap: _sendOtp),
        const SizedBox(height: 16),
      ],
    );
  }

  // ── Step 2: OTP verification ──────────────────────────────────────────────

  Widget _buildOtpStep() {
    return Column(
      key: const ValueKey('otp'),
      children: [
        // Back link
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () {
              for (final c in _otpCtrl) { c.clear(); }
              setState(() => _otpSent = false);
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.arrow_back_rounded,
                    size: 16, color: AppColors.primary),
                SizedBox(width: 4),
                Text('Back',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Heading
        const Text(
          'Verify your phone',
          style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.text),
        ),
        const SizedBox(height: 6),
        Text(
          'Enter the 6-digit code sent to\n${_phoneCtrl.text.trim()}',
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 13, color: AppColors.secondaryText, height: 1.5),
        ),
        const SizedBox(height: 24),

        // 6 OTP boxes
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (i) => _OtpBox(
            controller: _otpCtrl[i],
            focusNode: _otpFocus[i],
            onChanged: (val) {
              if (val.length == 1 && i < 5) {
                _otpFocus[i + 1].requestFocus();
              } else if (val.isEmpty && i > 0) {
                _otpFocus[i - 1].requestFocus();
              }
            },
          )),
        ),
        const SizedBox(height: 24),

        // Verify button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: _loading ? null : _verifyOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.surface,
              disabledBackgroundColor:
                  AppColors.primary.withValues(alpha: 0.5),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: _loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Verify & Create Account',
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 16),

        // Resend
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Didn't receive the code? ",
                style: TextStyle(fontSize: 13, color: AppColors.secondaryText)),
            GestureDetector(
              onTap: _resendOtp,
              child: const Text('Resend',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary)),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ── OTP single digit box ──────────────────────────────────────────────────────

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 52,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        onChanged: onChanged,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
            fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: AppColors.background,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}

// ── Shared auth widgets ───────────────────────────────────────────────────────

class _InputField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const _InputField({
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.secondaryText),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              keyboardType: keyboardType,
              style: const TextStyle(fontSize: 14, color: AppColors.text),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(
                    color: AppColors.hintText, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(label,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _GoogleButton extends StatelessWidget {
  final VoidCallback onTap;
  const _GoogleButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.border, width: 1.5),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.g_mobiledata_rounded,
                size: 24, color: AppColors.primary),
            SizedBox(width: 10),
            Text('Continue with Google',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text)),
          ],
        ),
      ),
    );
  }
}
