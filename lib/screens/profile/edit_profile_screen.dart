import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/session_manager.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, String> initialData;

  const EditProfileScreen({super.key, required this.initialData});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _dobController;
  late TextEditingController _occupationController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _nativeVillageController;

  String _selectedGender = 'Male';
  String? _avatarUrl;

  final List<Map<String, String>> _genderOptions = const [
    {'value': 'Male', 'label': 'Male / પુરુષ'},
    {'value': 'Female', 'label': 'Female / સ્ત્રી'},
    {'value': 'Other', 'label': 'Other / અન્ય'},
  ];

  static String _normalizeGender(String? raw) {
    if (raw == null) return 'Male';
    final trimmed = raw.trim();
    if (trimmed == 'પુરુષ' || trimmed.toLowerCase() == 'male') {
      return 'Male';
    } else if (trimmed == 'સ્ત્રી' || trimmed.toLowerCase() == 'female') {
      return 'Female';
    } else if (trimmed == 'અન્ય' || trimmed.toLowerCase() == 'other') {
      return 'Other';
    }
    return 'Male';
  }

  final List<String> _presetAvatars = const [
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=400&q=80',
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialData['name'] ?? SessionManager.userName);
    _dobController = TextEditingController(text: widget.initialData['dob'] ?? '14 Aug 1990');
    _occupationController = TextEditingController(text: widget.initialData['occupation'] ?? 'Businessman');
    _emailController = TextEditingController(text: widget.initialData['email'] ?? 'vikram@mail.com');
    _addressController = TextEditingController(text: widget.initialData['address'] ?? '12, Lake View, Adajan, Surat, Gujarat');
    _nativeVillageController = TextEditingController(text: widget.initialData['village'] ?? 'Madhapar, Kutch');

    _selectedGender = _normalizeGender(widget.initialData['gender']);
    _avatarUrl = widget.initialData['avatarUrl'] ?? _presetAvatars[0];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _occupationController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _nativeVillageController.dispose();
    super.dispose();
  }

  Future<void> _selectDateOfBirth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 8, 14),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: context.primary, onPrimary: context.onPrimary, surface: context.card, onSurface: context.textPrimary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      setState(() {
        _dobController.text = '${picked.day} ${months[picked.month - 1]} ${picked.year}';
      });
    }
  }

  void _openPhotoPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Change Profile Photo',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
            ),
            const SizedBox(height: 14),
            Material(
              type: MaterialType.transparency,
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: Icon(Icons.camera_alt, color: context.primary),
                ),
                title: const Text('Take Photo with Camera'),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _avatarUrl = _presetAvatars[1]);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile photo updated!')));
                },
              ),
            ),
            Material(
              type: MaterialType.transparency,
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: context.accentYellowBg, shape: BoxShape.circle),
                  child: Icon(Icons.photo_library, color: context.accentYellow),
                ),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(ctx);
                  setState(() => _avatarUrl = _presetAvatars[2]);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile photo updated!')));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      final updatedName = _nameController.text.trim();

      final updatedData = {
        'name': updatedName,
        'dob': _dobController.text.trim(),
        'gender': _selectedGender,
        'occupation': _occupationController.text.trim(),
        'email': _emailController.text.trim(),
        'address': _addressController.text.trim(),
        'village': _nativeVillageController.text.trim(),
        'avatarUrl': _avatarUrl ?? _presetAvatars[0],
      };

      // Persist the updated profile data across the app
      await SessionManager.updateProfile(updatedData);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('Profile updated successfully!'), backgroundColor: context.success));

      Navigator.pop(context, updatedData);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.primary,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.onPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: TextStyle(color: context.onPrimary, fontSize: 19, fontWeight: FontWeight.bold, fontFamily: 'serif'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar with Camera Badge
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: context.tertiary, width: 3),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: ClipOval(
                              child: Image.network(
                                _avatarUrl ?? _presetAvatars[0],
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Icon(Icons.person, size: 54, color: context.textSecondary),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _openPhotoPicker,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: context.tertiary,
                                shape: BoxShape.circle,
                                border: Border.all(color: context.card, width: 2),
                              ),
                              child: Icon(Icons.camera_alt, size: 16, color: context.textPrimary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _openPhotoPicker,
                        child: Text(
                          'Change Profile Photo',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Personal Information Section
                      _buildSectionCard(
                        context,
                        title: 'Personal Details',
                        children: [
                          _buildTextField(label: 'Full Name', controller: _nameController, icon: Icons.person_outline, validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null),
                          const SizedBox(height: 14),
                          GestureDetector(
                            onTap: _selectDateOfBirth,
                            child: AbsorbPointer(
                              child: _buildTextField(label: 'Date of Birth', controller: _dobController, icon: Icons.calendar_today_outlined),
                            ),
                          ),
                          const SizedBox(height: 14),
                          _buildGenderDropdown(context),
                          const SizedBox(height: 14),
                          _buildTextField(label: 'Occupation', controller: _occupationController, icon: Icons.work_outline),
                          const SizedBox(height: 14),
                          _buildTextField(label: 'Native Village (Gam in Kutch)', controller: _nativeVillageController, icon: Icons.holiday_village_outlined),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Contact & Residence Section
                      _buildSectionCard(
                        context,
                        title: 'Contact & Residence',
                        children: [
                          _buildTextField(label: 'Email Address', controller: _emailController, icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                          const SizedBox(height: 14),
                          _buildTextField(label: 'Residential Address', controller: _addressController, icon: Icons.location_on_outlined, maxLines: 2),
                        ],
                      ),

                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),

              // Save Changes Button
              ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.primary,
                  foregroundColor: context.onPrimary,
                  minimumSize: const Size.fromHeight(45),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Save Profile Changes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: context.textPrimary),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: context.primary, size: 20),
            fillColor: context.inputBg,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderDropdown(BuildContext context) {
    final validValues = _genderOptions.map((e) => e['value']!).toSet();
    final effectiveValue = validValues.contains(_selectedGender) ? _selectedGender : 'Male';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender / જાતિ',
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: context.inputBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: context.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: effectiveValue,
              items: _genderOptions.map((opt) {
                return DropdownMenuItem<String>(
                  value: opt['value']!,
                  child: Text(
                    opt['label']!,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: context.textPrimary),
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedGender = val);
              },
            ),
          ),
        ),
      ],
    );
  }
}
