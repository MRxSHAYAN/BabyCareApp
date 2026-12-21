import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/profile.dart';

// ── EditProfileScreen ─────────────────────────────────────────────────────────
//
// All fields are pre-filled from ProfileNotifier.
// Save flow: validate → 700 ms loading state → notifier.save() → pop.
//
// Image picking: add `image_picker: ^2.1.0` to pubspec.yaml and replace
// _loadDemoImage() with:
//   final file = await ImagePicker().pickImage(source: ImageSource.gallery);
//   if (file != null) setState(() => _imageBytes = await file.readAsBytes());
//
// Phone OTP: replace _generateOtp() with Firebase phone verification.
// See lib/backend/firebase/README.md for the full setup guide.

class EditProfileScreen extends StatefulWidget {
  final ProfileNotifier notifier;
  const EditProfileScreen({super.key, required this.notifier});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _fullName;
  late final TextEditingController _username;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _dob;
  late final TextEditingController _address;
  late final TextEditingController _city;
  late final TextEditingController _postalCode;
  late final TextEditingController _country;

  String _gender = '';
  Uint8List? _imageBytes;
  String? _networkImageUrl;
  bool _saving = false;
  bool _phoneVerified = false;

  @override
  void initState() {
    super.initState();
    final p = widget.notifier.profile;
    _fullName   = TextEditingController(text: p.fullName);
    _username   = TextEditingController(text: p.username);
    _email      = TextEditingController(text: p.email);
    _phone      = TextEditingController(text: p.phone);
    _dob        = TextEditingController(text: p.dateOfBirth);
    _address    = TextEditingController(text: p.address);
    _city       = TextEditingController(text: p.city);
    _postalCode = TextEditingController(text: p.postalCode);
    _country    = TextEditingController(text: p.country);
    _gender     = p.gender;
    _networkImageUrl = p.networkImageUrl;
    if (p.imageBytes != null) {
      _imageBytes = Uint8List.fromList(p.imageBytes!);
    }
  }

  @override
  void dispose() {
    _fullName.dispose();
    _username.dispose();
    _email.dispose();
    _phone.dispose();
    _dob.dispose();
    _address.dispose();
    _city.dispose();
    _postalCode.dispose();
    _country.dispose();
    super.dispose();
  }

  // ── Phone OTP ────────────────────────────────────────────────────────────────

  Future<void> _verifyPhone() async {
    final phone = _phone.text.trim();
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7 || digits.length > 15) {
      _showSnack('Enter a valid phone number first.', AppColors.error);
      return;
    }

    // Demo OTP — replace with Firebase phone verification.
    final otp = (100000 + (DateTime.now().millisecondsSinceEpoch % 900000)).toString();
    _showSnack('OTP sent to $phone  •  Demo code: $otp', AppColors.success, seconds: 6);

    final verified = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => OtpDialog(
        title: 'Verify Phone',
        subtitle: 'Enter the 6-digit code sent to\n$phone',
        expectedOtp: otp,
      ),
    );

    if (!mounted) return;

    if (verified == true) {
      setState(() => _phoneVerified = true);
      _showSnack('Phone number verified.', AppColors.success);
    }
  }

  // ── Image picker ──────────────────────────────────────────────────────────────

  Future<void> _showImageOptions() async {
    if (_saving) return;
    final choice = await showModalBottomSheet<_ImgAction>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text(
                'Profile Photo',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 16),
              _SheetRow(
                icon: Icons.photo_library_outlined,
                label: 'Choose from Gallery',
                onTap: () => Navigator.pop(ctx, _ImgAction.pick),
              ),
              const SizedBox(height: 8),
              if (_imageBytes != null || _networkImageUrl != null)
                _SheetRow(
                  icon: Icons.delete_outline_rounded,
                  label: 'Remove Photo',
                  color: AppColors.error,
                  onTap: () => Navigator.pop(ctx, _ImgAction.remove),
                ),
            ],
          ),
        ),
      ),
    );

    if (choice == _ImgAction.pick) {
      await _loadDemoImage();
    } else if (choice == _ImgAction.remove) {
      setState(() {
        _imageBytes = null;
        _networkImageUrl = null;
      });
    }
  }

  Future<void> _loadDemoImage() async {
    try {
      final data = await rootBundle.load('assets/icons/logo.png');
      setState(() {
        _imageBytes = data.buffer.asUint8List();
        _networkImageUrl = null;
      });
    } catch (_) {
      setState(() {
        _imageBytes = null;
        _networkImageUrl = null;
      });
    }
  }

  // ── Save ──────────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_saving) return;

    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 700));

    widget.notifier.save(UserProfile(
      fullName:        _fullName.text.trim(),
      username:        _username.text.trim(),
      email:           _email.text.trim(),
      phone:           _phone.text.trim(),
      dateOfBirth:     _dob.text.trim(),
      gender:          _gender,
      address:         _address.text.trim(),
      city:            _city.text.trim(),
      postalCode:      _postalCode.text.trim(),
      country:         _country.text.trim(),
      imageBytes:      _imageBytes?.toList(),
      networkImageUrl: _networkImageUrl,
    ));

    if (!mounted) return;
    setState(() => _saving = false);
    _showSnack('Profile updated.', AppColors.success);
    Navigator.pop(context);
  }

  void _showSnack(String msg, Color color, {int seconds = 3}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontSize: 13)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      duration: Duration(seconds: seconds),
    ));
  }

  // ── Build ─────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top bar
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _saving ? null : () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded,
                        size: 22, color: AppColors.text),
                  ),
                  const Expanded(
                    child: Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Form
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  // Avatar
                  Center(
                    child: GestureDetector(
                      onTap: _showImageOptions,
                      child: Stack(
                        children: [
                          _ProfileAvatar(
                            imageBytes: _imageBytes,
                            networkImageUrl: _networkImageUrl,
                            size: 90,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AppColors.surface, width: 2),
                              ),
                              child: const Icon(Icons.camera_alt_outlined,
                                  size: 14, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: TextButton(
                      onPressed: _saving ? null : _showImageOptions,
                      child: const Text(
                        'Change Photo',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Personal info
                  const _Label('Personal Information'),
                  const SizedBox(height: 10),
                  _Field(
                    controller: _fullName,
                    label: 'Full Name',
                    icon: Icons.person_outline_rounded,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Full name is required' : null,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    controller: _username,
                    label: 'Username',
                    icon: Icons.alternate_email_rounded,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Username is required' : null,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    controller: _email,
                    label: 'Email Address',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Email is required';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // Phone — field + verify button stacked cleanly
                  _Field(
                    controller: _phone,
                    label: 'Phone Number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    suffix: _phoneVerified
                        ? const Icon(Icons.verified_rounded,
                            color: AppColors.success, size: 18)
                        : null,
                    borderColor: _phoneVerified ? AppColors.success : null,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Phone is required';
                      final d = v.replaceAll(RegExp(r'\D'), '');
                      if (d.length < 7 || d.length > 15) return 'Enter a valid number';
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  // Verify button sits below the field — no layout conflict
                  if (!_phoneVerified)
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: OutlinedButton.icon(
                        onPressed: _saving ? null : _verifyPhone,
                        icon: const Icon(Icons.verified_user_outlined, size: 16),
                        label: const Text('Verify Phone Number'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          textStyle: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.successLight,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: AppColors.success.withValues(alpha: 0.3)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle_rounded,
                              size: 15, color: AppColors.success),
                          SizedBox(width: 8),
                          Text(
                            'Phone number verified',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),

                  _DateField(controller: _dob),
                  const SizedBox(height: 12),
                  _GenderField(
                    value: _gender,
                    onChanged: _saving
                        ? null
                        : (v) => setState(() => _gender = v ?? ''),
                  ),

                  const SizedBox(height: 24),

                  // Address
                  const _Label('Delivery Address'),
                  const SizedBox(height: 10),
                  _Field(
                    controller: _address,
                    label: 'Street Address',
                    icon: Icons.home_outlined,
                    optional: true,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    controller: _city,
                    label: 'City',
                    icon: Icons.location_city_outlined,
                    optional: true,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    controller: _postalCode,
                    label: 'Postal Code',
                    icon: Icons.markunread_mailbox_outlined,
                    keyboardType: TextInputType.number,
                    optional: true,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    controller: _country,
                    label: 'Country',
                    icon: Icons.flag_outlined,
                    optional: true,
                  ),
                  const SizedBox(height: 32),

                  // Save button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor:
                            AppColors.primary.withValues(alpha: 0.5),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white),
                            )
                          : const Text(
                              'Save Changes',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w700),
                            ),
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

// ── Public avatar widget ──────────────────────────────────────────────────────
// Used in ProfileScreen so both screens show the same image source.

class ProfileAvatar extends StatelessWidget {
  final List<int>? imageBytes;
  final String? networkImageUrl;
  final double size;

  const ProfileAvatar({
    super.key,
    this.imageBytes,
    this.networkImageUrl,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return _ProfileAvatar(
      imageBytes: imageBytes != null ? Uint8List.fromList(imageBytes!) : null,
      networkImageUrl: networkImageUrl,
      size: size,
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final Uint8List? imageBytes;
  final String? networkImageUrl;
  final double size;

  const _ProfileAvatar({
    this.imageBytes,
    this.networkImageUrl,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    if (imageBytes != null) {
      return ClipOval(
        child: Image.memory(imageBytes!,
            width: size, height: size, fit: BoxFit.cover),
      );
    }
    if (networkImageUrl != null) {
      return ClipOval(
        child: Image.network(
          networkImageUrl!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _AvatarPlaceholder(size: size),
        ),
      );
    }
    return _AvatarPlaceholder(size: size);
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  final double size;
  const _AvatarPlaceholder({required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        'assets/icons/logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          color: AppColors.primaryLight,
          child: Icon(Icons.person_rounded,
              color: AppColors.primary, size: size * 0.5),
        ),
      ),
    );
  }
}

// ── OTP dialog — shared by Register and Edit Profile ─────────────────────────

class OtpDialog extends StatefulWidget {
  final String title;
  final String subtitle;
  final String expectedOtp;

  const OtpDialog({
    super.key,
    required this.title,
    required this.subtitle,
    required this.expectedOtp,
  });

  @override
  State<OtpDialog> createState() => _OtpDialogState();
}

class _OtpDialogState extends State<OtpDialog> {
  final List<TextEditingController> _ctrl =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focus = List.generate(6, (_) => FocusNode());
  String? _errorMsg;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in _ctrl) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  Future<void> _verify() async {
    final entered = _ctrl.map((c) => c.text).join();
    if (entered.length < 6) {
      setState(() => _errorMsg = 'Enter all 6 digits');
      return;
    }
    if (entered != widget.expectedOtp) {
      setState(() => _errorMsg = 'Incorrect code — please try again');
      for (final c in _ctrl) {
        c.clear();
      }
      _focus[0].requestFocus();
      return;
    }
    setState(() {
      _errorMsg = null;
      _loading = true;
    });
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.shield_outlined,
                  color: AppColors.primary, size: 26),
            ),
            const SizedBox(height: 14),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.secondaryText,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),

            // 6 OTP boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (i) {
                return _OtpCell(
                  controller: _ctrl[i],
                  focusNode: _focus[i],
                  onChanged: (val) {
                    if (val.length == 1 && i < 5) {
                      _focus[i + 1].requestFocus();
                    } else if (val.isEmpty && i > 0) {
                      _focus[i - 1].requestFocus();
                    }
                  },
                );
              }),
            ),

            if (_errorMsg != null) ...[
              const SizedBox(height: 10),
              Text(
                _errorMsg!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],

            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                        _loading ? null : () => Navigator.pop(context, false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _loading ? null : _verify,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: _loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Verify',
                            style: TextStyle(fontWeight: FontWeight.w700)),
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

class _OtpCell extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpCell({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 50,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        onChanged: onChanged,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: AppColors.background,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }
}

// ── Form field widgets ────────────────────────────────────────────────────────

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.secondaryText,
        letterSpacing: 0.6,
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool optional;
  final Widget? suffix;
  final Color? borderColor;

  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.optional = false,
    this.suffix,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final border = borderColor ?? AppColors.border;
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: AppColors.text),
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: optional ? '$label (optional)' : label,
        labelStyle:
            const TextStyle(fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: suffix != null
            ? Padding(padding: const EdgeInsets.only(right: 10), child: suffix)
            : null,
        suffixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
        errorStyle: const TextStyle(fontSize: 11, color: AppColors.error),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final TextEditingController controller;
  const _DateField({required this.controller});

  Future<void> _pick(BuildContext context) async {
    DateTime initial = DateTime(1992, 3, 15);
    final parts = controller.text.split(' ');
    if (parts.length == 3) {
      const months = [
        '',
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      final m = months.indexOf(parts[1]);
      final d = int.tryParse(parts[0]) ?? 15;
      final y = int.tryParse(parts[2]) ?? 1992;
      if (m > 0) initial = DateTime(y, m, d);
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1930),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            surface: AppColors.surface,
            onSurface: AppColors.text,
          ),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      const months = [
        '',
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      controller.text =
          '${picked.day} ${months[picked.month]} ${picked.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: () => _pick(context),
      style: const TextStyle(fontSize: 14, color: AppColors.text),
      decoration: InputDecoration(
        labelText: 'Date of Birth (optional)',
        labelStyle:
            const TextStyle(fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 14, right: 10),
          child: Icon(Icons.cake_outlined,
              size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: const Icon(Icons.calendar_today_outlined,
            size: 16, color: AppColors.hintText),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

class _GenderField extends StatelessWidget {
  final String value;
  final ValueChanged<String?>? onChanged;
  const _GenderField({required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value.isEmpty ? null : value,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Gender (optional)',
        labelStyle:
            const TextStyle(fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 14, right: 10),
          child: Icon(Icons.wc_outlined,
              size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      style: const TextStyle(fontSize: 14, color: AppColors.text),
      dropdownColor: AppColors.surface,
      icon: const Icon(Icons.keyboard_arrow_down_rounded,
          color: AppColors.hintText),
      items: const [
        DropdownMenuItem(value: 'Female', child: Text('Female')),
        DropdownMenuItem(value: 'Male',   child: Text('Male')),
        DropdownMenuItem(value: 'Other',  child: Text('Other')),
        DropdownMenuItem(
            value: 'Prefer not to say', child: Text('Prefer not to say')),
      ],
    );
  }
}

class _SheetRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _SheetRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.text,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ImgAction { pick, remove }
