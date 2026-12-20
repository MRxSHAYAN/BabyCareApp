import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:babycare/app/theme/app_colors.dart';
import 'package:babycare/core/data/profile.dart';

// ── EditProfileScreen ─────────────────────────────────────────────────────────
// Receives the ProfileNotifier from the caller.
// On save: validates → shows loading → calls notifier.save() → pops.
//
// Image picking: image_picker is not in pubspec, so selection is simulated.
// When you add image_picker later, replace _pickImage() with:
//
//   final picker = ImagePicker();
//   final file = await picker.pickImage(source: ImageSource.gallery);
//   if (file != null) {
//     final bytes = await file.readAsBytes();
//     setState(() { _imageBytes = bytes; });
//   }

class EditProfileScreen extends StatefulWidget {
  final ProfileNotifier notifier;
  const EditProfileScreen({super.key, required this.notifier});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // Text controllers — pre-filled from the current profile.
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
  Uint8List? _imageBytes;         // locally picked image bytes
  String? _networkImageUrl;       // existing network URL
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.notifier.profile;
    _fullName    = TextEditingController(text: p.fullName);
    _username    = TextEditingController(text: p.username);
    _email       = TextEditingController(text: p.email);
    _phone       = TextEditingController(text: p.phone);
    _dob         = TextEditingController(text: p.dateOfBirth);
    _address     = TextEditingController(text: p.address);
    _city        = TextEditingController(text: p.city);
    _postalCode  = TextEditingController(text: p.postalCode);
    _country     = TextEditingController(text: p.country);
    _gender      = p.gender;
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

  // ── Image picker ────────────────────────────────────────────────────────────
  // Shows an action sheet with Gallery / Remove options.
  // Actual gallery access requires image_picker; for now a demo image is used
  // so the preview, replacement, and removal flows all work visibly.
  //
  // To wire real gallery access: add `image_picker: ^2.1.0` to pubspec.yaml,
  // then replace _loadDemoImage() with the ImagePicker call shown above.

  Future<void> _showImageOptions() async {
    if (_saving) return;
    final choice = await showModalBottomSheet<_ImageAction>(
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
              _SheetOption(
                icon: Icons.photo_library_outlined,
                label: 'Choose from Gallery',
                onTap: () => Navigator.pop(ctx, _ImageAction.pick),
              ),
              const SizedBox(height: 8),
              if (_imageBytes != null || _networkImageUrl != null)
                _SheetOption(
                  icon: Icons.delete_outline_rounded,
                  label: 'Remove Photo',
                  color: AppColors.error,
                  onTap: () => Navigator.pop(ctx, _ImageAction.remove),
                ),
            ],
          ),
        ),
      ),
    );

    if (choice == _ImageAction.pick) {
      await _loadDemoImage();
    } else if (choice == _ImageAction.remove) {
      setState(() {
        _imageBytes = null;
        _networkImageUrl = null;
      });
    }
  }

  // Loads a bundled asset byte array as a stand-in for a gallery pick.
  // The image bytes are carried through the save flow and stored in the
  // ProfileNotifier, so the ProfileScreen avatar updates immediately.
  Future<void> _loadDemoImage() async {
    try {
      final data =
          await rootBundle.load('assets/icons/logo.png');
      setState(() {
        _imageBytes = data.buffer.asUint8List();
        _networkImageUrl = null; // local pick overrides the network URL
      });
    } catch (_) {
      // Asset not readable; fall back to clearing the image so the app
      // doesn't crash. The user will see the default placeholder.
      setState(() {
        _imageBytes = null;
        _networkImageUrl = null;
      });
    }
  }

  // ── Save ────────────────────────────────────────────────────────────────────

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_saving) return;

    setState(() => _saving = true);

    // Simulate a brief async operation (replace with Firestore write later).
    await Future.delayed(const Duration(milliseconds: 700));

    final updated = UserProfile(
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
    );

    widget.notifier.save(updated);

    if (!mounted) return;
    setState(() => _saving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profile updated successfully.',
            style: TextStyle(fontSize: 13)),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  // ── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Column(
          children: [
            _TopBar(saving: _saving),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  children: [
                    // ── Avatar ──────────────────────────────────────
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
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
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

                    // ── Personal information ────────────────────────
                    _SectionLabel('Personal Information'),
                    const SizedBox(height: 10),
                    _Field(
                      controller: _fullName,
                      label: 'Full Name',
                      icon: Icons.person_outline_rounded,
                      validator: (v) =>
                          (v == null || v.trim().isEmpty)
                              ? 'Full name is required'
                              : null,
                    ),
                    const SizedBox(height: 12),
                    _Field(
                      controller: _username,
                      label: 'Username',
                      icon: Icons.alternate_email_rounded,
                      validator: (v) =>
                          (v == null || v.trim().isEmpty)
                              ? 'Username is required'
                              : null,
                    ),
                    const SizedBox(height: 12),
                    _Field(
                      controller: _email,
                      label: 'Email Address',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Email is required';
                        }
                        final ok = RegExp(
                                r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                            .hasMatch(v.trim());
                        return ok ? null : 'Enter a valid email address';
                      },
                    ),
                    const SizedBox(height: 12),
                    _Field(
                      controller: _phone,
                      label: 'Phone Number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Phone number is required';
                        }
                        final digits = v.replaceAll(RegExp(r'\D'), '');
                        if (digits.length < 7 || digits.length > 15) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    _DateField(
                      controller: _dob,
                      label: 'Date of Birth',
                      icon: Icons.cake_outlined,
                    ),
                    const SizedBox(height: 12),
                    _GenderField(
                      value: _gender,
                      onChanged: _saving
                          ? null
                          : (v) => setState(() => _gender = v ?? ''),
                    ),

                    const SizedBox(height: 24),

                    // ── Address ─────────────────────────────────────
                    _SectionLabel('Delivery Address'),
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

                    // ── Save button ─────────────────────────────────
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
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Save Changes',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Page top bar ──────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final bool saving;
  const _TopBar({required this.saving});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
        child: Row(
          children: [
            IconButton(
              onPressed: saving ? null : () => Navigator.pop(context),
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
    );
  }
}

// ── Profile avatar ────────────────────────────────────────────────────────────
// Used in both EditProfileScreen and ProfileScreen so both show the same image.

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

// Private version accepts Uint8List directly.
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
        child: Image.memory(
          imageBytes!,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    }
    if (networkImageUrl != null) {
      return ClipOval(
        child: Image.network(
          networkImageUrl!,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _Placeholder(size: size),
        ),
      );
    }
    return _Placeholder(size: size);
  }
}

class _Placeholder extends StatelessWidget {
  final double size;
  const _Placeholder({required this.size});

  @override
  Widget build(BuildContext context) {
    // Use the app logo asset as the default avatar placeholder
    // so there is never a generic icon where a face should be.
    return ClipOval(
      child: Image.asset(
        'assets/icons/logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.person_rounded,
              color: AppColors.primary, size: size * 0.5),
        ),
      ),
    );
  }
}

// ── Form helpers ──────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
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

  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.optional = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: AppColors.text),
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: optional ? '$label (optional)' : label,
        labelStyle: const TextStyle(
            fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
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
          borderSide:
              const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: AppColors.error, width: 1.5),
        ),
        errorStyle: const TextStyle(fontSize: 11, color: AppColors.error),
      ),
    );
  }
}

// Date of birth — taps open a date picker.
class _DateField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  const _DateField({
    required this.controller,
    required this.label,
    required this.icon,
  });

  Future<void> _pick(BuildContext context) async {
    DateTime initial = DateTime(1992, 3, 15);
    if (controller.text.isNotEmpty) {
      try {
        // Try to parse our display format "15 Mar 1992".
        final parts = controller.text.split(' ');
        if (parts.length == 3) {
          const months = [
            '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
            'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
          ];
          final m = months.indexOf(parts[1]);
          final d = int.tryParse(parts[0]) ?? 15;
          final y = int.tryParse(parts[2]) ?? 1992;
          if (m > 0) initial = DateTime(y, m, d);
        }
      } catch (_) {}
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
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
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
        labelText: '$label (optional)',
        labelStyle: const TextStyle(
            fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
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
          borderSide:
              const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}

// Gender — dropdown.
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
        labelStyle: const TextStyle(
            fontSize: 13, color: AppColors.secondaryText),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 14, right: 10),
          child: Icon(Icons.wc_outlined,
              size: 18, color: AppColors.secondaryText),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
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
          borderSide:
              const BorderSide(color: AppColors.primary, width: 1.5),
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

// ── Bottom sheet option row ───────────────────────────────────────────────────

class _SheetOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  const _SheetOption({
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

enum _ImageAction { pick, remove }
