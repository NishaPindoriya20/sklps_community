import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/session_manager.dart';
import 'business_directory_screen.dart';

class AddBusinessScreen extends StatefulWidget {
  const AddBusinessScreen({super.key});

  @override
  State<AddBusinessScreen> createState() => _AddBusinessScreenState();
}

class _AddBusinessScreenState extends State<AddBusinessScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _ownerCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _webCtrl;
  late final TextEditingController _estYearCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _descCtrl;

  String _selectedCategory = 'Jewellery';
  String _selectedType = 'Retail';

  final List<String> _categories = const [
    'Jewellery',
    'Textiles & Garments',
    'Real Estate & Civil',
    'Agriculture & Spices',
    'IT & Electronics',
    'Food & Hospitality',
    'Automobile & Transport',
    'Healthcare & Pharma',
    'Legal & Financial Services',
  ];

  final List<String> _businessTypes = const [
    'Retail',
    'Service',
    'Wholesale',
    'Manufacturing',
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _ownerCtrl = TextEditingController(text: SessionManager.userName);
    _phoneCtrl = TextEditingController(text: SessionManager.userMobile ?? '+91 98250 12345');
    _emailCtrl = TextEditingController();
    _webCtrl = TextEditingController();
    _estYearCtrl = TextEditingController(text: DateTime.now().year.toString());
    _cityCtrl = TextEditingController(text: 'Surat');
    _stateCtrl = TextEditingController(text: 'Gujarat');
    _countryCtrl = TextEditingController(text: 'India');
    _addressCtrl = TextEditingController();
    _descCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ownerCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _webCtrl.dispose();
    _estYearCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _countryCtrl.dispose();
    _addressCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Jewellery':
        return Icons.diamond_outlined;
      case 'Textiles & Garments':
        return Icons.shopping_bag_outlined;
      case 'Real Estate & Civil':
        return Icons.apartment_outlined;
      case 'Agriculture & Spices':
        return Icons.eco_outlined;
      case 'IT & Electronics':
        return Icons.computer_outlined;
      case 'Food & Hospitality':
        return Icons.restaurant_outlined;
      case 'Automobile & Transport':
        return Icons.local_shipping_outlined;
      case 'Healthcare & Pharma':
        return Icons.local_hospital_outlined;
      case 'Legal & Financial Services':
        return Icons.account_balance_outlined;
      default:
        return Icons.storefront_outlined;
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newBiz = SamajBusiness(
        id: 'biz_${DateTime.now().millisecondsSinceEpoch}',
        name: _nameCtrl.text.trim(),
        owner: _ownerCtrl.text.trim(),
        category: _selectedCategory,
        subCategory: 'General $_selectedCategory',
        type: _selectedType,
        description: _descCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        state: _stateCtrl.text.trim(),
        country: _countryCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        email: _emailCtrl.text.trim().isNotEmpty
            ? _emailCtrl.text.trim()
            : 'contact@${_nameCtrl.text.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}.com',
        website: _webCtrl.text.trim().isNotEmpty
            ? _webCtrl.text.trim()
            : 'www.${_nameCtrl.text.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}.com',
        establishedYear: _estYearCtrl.text.trim().isNotEmpty
            ? _estYearCtrl.text.trim()
            : DateTime.now().year.toString(),
        icon: _getIconForCategory(_selectedCategory),
      );

      Navigator.pop(context, newBiz);
    }
  }

  InputDecoration _inputDecoration(BuildContext context, {required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: context.textHint, fontSize: 13),
      filled: true,
      fillColor: context.inputBg,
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
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: context.textPrimary,
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: context.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: context.primary, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                  color: context.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: context.border, height: 1),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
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
          'Register Business',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: context.onPrimary,
            fontFamily: 'serif',
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Banner note
              Container(
                padding: const EdgeInsets.all(14),
                margin: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(
                  color: context.tertiary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.tertiary.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.verified_rounded, color: context.tertiary, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'List your venture in the official SKLPS directory to reach thousands of community members and businesses worldwide.',
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                          color: context.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 1. Business Overview
              _buildSectionCard(
                context,
                title: 'Business Overview',
                icon: Icons.storefront_rounded,
                children: [
                  _buildFieldLabel(context, 'Business / Company Name *'),
                  TextFormField(
                    controller: _nameCtrl,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'e.g. Patel Brothers Exports Ltd.'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter business name' : null,
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Category *'),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: context.inputBg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: context.border),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: _selectedCategory,
                                  items: _categories.map((cat) {
                                    return DropdownMenuItem(
                                      value: cat,
                                      child: Text(
                                        cat,
                                        style: TextStyle(fontSize: 12.5, color: context.textPrimary),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _selectedCategory = val);
                                  },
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
                            _buildFieldLabel(context, 'Business Type *'),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: context.inputBg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: context.border),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: _selectedType,
                                  items: _businessTypes.map((type) {
                                    return DropdownMenuItem(
                                      value: type,
                                      child: Text(type, style: TextStyle(fontSize: 12.5, color: context.textPrimary)),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _selectedType = val);
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Established Year'),
                  TextFormField(
                    controller: _estYearCtrl,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'e.g. 2012'),
                  ),
                ],
              ),

              // 2. Owner & Contact Information
              _buildSectionCard(
                context,
                title: 'Proprietor & Contacts',
                icon: Icons.person_pin_rounded,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Owner / Proprietor *'),
                            TextFormField(
                              controller: _ownerCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'Full Name'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Phone Number *'),
                            TextFormField(
                              controller: _phoneCtrl,
                              keyboardType: TextInputType.phone,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: '+91 98250...'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Official Email'),
                            TextFormField(
                              controller: _emailCtrl,
                              keyboardType: TextInputType.emailAddress,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'office@company.com'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Website (Optional)'),
                            TextFormField(
                              controller: _webCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'www.company.com'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // 3. Location & Address
              _buildSectionCard(
                context,
                title: 'Location & Address',
                icon: Icons.location_on_rounded,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'City *'),
                            TextFormField(
                              controller: _cityCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'City'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'State *'),
                            TextFormField(
                              controller: _stateCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'State'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Country *'),
                            TextFormField(
                              controller: _countryCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'Country'),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Office / Shop Address *'),
                  TextFormField(
                    controller: _addressCtrl,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'Shop no., Complex, Street, Area'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter address' : null,
                  ),
                ],
              ),

              // 4. Description
              _buildSectionCard(
                context,
                title: 'About Services / Products',
                icon: Icons.description_outlined,
                children: [
                  _buildFieldLabel(context, 'Business Description *'),
                  TextFormField(
                    controller: _descCtrl,
                    maxLines: 4,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(
                      context,
                      hint: 'Describe your products, services, certifications, and special offers for community members...',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter description' : null,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Submit Button
              ElevatedButton.icon(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.primary,
                  foregroundColor: context.onPrimary,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
                label: const Text(
                  'Register & List in Directory',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
