import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/session_manager.dart';
import 'samaj_job_model.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _salaryCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _respCtrl;
  late final TextEditingController _reqCtrl;
  late final TextEditingController _personCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;

  String _selectedJobType = 'Full-Time';
  String _selectedCategory = 'Accounting & Finance';
  String _selectedExp = '1-3 yrs';

  final List<String> _jobTypes = const [
    'Full-Time',
    'Part-Time',
    'Internship',
    'Remote',
    'Contract',
  ];

  final List<String> _categories = const [
    'Accounting & Finance',
    'IT & Software',
    'Manufacturing',
    'Civil & Construction',
    'Logistics & Supply Chain',
    'Sales & Marketing',
    'Administration',
    'Healthcare & Medical',
  ];

  final List<String> _experiences = const [
    'Freshers (0-1 yr)',
    '1-3 yrs',
    '2-4 yrs',
    '3-5 yrs',
    '5+ yrs',
  ];

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController();
    _companyCtrl = TextEditingController();
    _locationCtrl = TextEditingController(text: 'Surat, Gujarat');
    _salaryCtrl = TextEditingController(text: '₹30,000 – 45,000 / mo');
    _descCtrl = TextEditingController();
    _respCtrl = TextEditingController();
    _reqCtrl = TextEditingController();
    _personCtrl = TextEditingController(text: SessionManager.userName);
    _phoneCtrl = TextEditingController(text: SessionManager.userMobile ?? '+91 98250 12345');
    _emailCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _companyCtrl.dispose();
    _locationCtrl.dispose();
    _salaryCtrl.dispose();
    _descCtrl.dispose();
    _respCtrl.dispose();
    _reqCtrl.dispose();
    _personCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Accounting & Finance':
        return Icons.account_balance_wallet_outlined;
      case 'IT & Software':
        return Icons.laptop_chromebook_rounded;
      case 'Manufacturing':
        return Icons.factory_outlined;
      case 'Civil & Construction':
        return Icons.engineering_outlined;
      case 'Logistics & Supply Chain':
        return Icons.local_shipping_outlined;
      case 'Sales & Marketing':
        return Icons.campaign_outlined;
      case 'Healthcare & Medical':
        return Icons.local_hospital_outlined;
      default:
        return Icons.work_outline_rounded;
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final responsibilities = _respCtrl.text.trim().isNotEmpty
          ? _respCtrl.text.split('\n').where((s) => s.trim().isNotEmpty).toList()
          : [
              'Execute daily operational tasks with efficiency.',
              'Collaborate closely with team members and report to management.',
            ];
      final requirements = _reqCtrl.text.trim().isNotEmpty
          ? _reqCtrl.text.split('\n').where((s) => s.trim().isNotEmpty).toList()
          : [
              'Relevant qualification or degree in the field.',
              'Good communication and interpersonal skills.',
            ];

      final newJob = SamajJob(
        id: 'job_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleCtrl.text.trim(),
        company: _companyCtrl.text.trim(),
        jobType: _selectedJobType,
        location: _locationCtrl.text.trim(),
        experience: _selectedExp,
        salary: _salaryCtrl.text.trim().isNotEmpty ? _salaryCtrl.text.trim() : 'Competitive / Negotiable',
        description: _descCtrl.text.trim(),
        postedAgo: 'Just now',
        category: _selectedCategory,
        icon: _getIconForCategory(_selectedCategory),
        responsibilities: responsibilities,
        requirements: requirements,
        skills: ['Professional', _selectedCategory],
        aboutCompany: '${_companyCtrl.text.trim()} is an active member organization of the SKLPS community.',
        contactEmail: _emailCtrl.text.trim().isNotEmpty
            ? _emailCtrl.text.trim()
            : 'hr@${_companyCtrl.text.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}.com',
        contactPhone: _phoneCtrl.text.trim(),
        contactPerson: _personCtrl.text.trim(),
      );

      Navigator.pop(context, newJob);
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
          'Post a Job Opening',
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
              // Info Banner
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
                    Icon(Icons.stars_rounded, color: context.tertiary, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Connect directly with skilled and reliable candidates from the SKLPS community across India and global chapters.',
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

              // 1. Role & Organization
              _buildSectionCard(
                context,
                title: 'Role & Organization',
                icon: Icons.business_center_rounded,
                children: [
                  _buildFieldLabel(context, 'Job Title *'),
                  TextFormField(
                    controller: _titleCtrl,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'e.g. Senior Accountant, Flutter Developer'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter job title' : null,
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Company / Organization Name *'),
                  TextFormField(
                    controller: _companyCtrl,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'e.g. Patel Brothers Exports Ltd.'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter company name' : null,
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Job Category *'),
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
                            child: Text(cat, style: TextStyle(fontSize: 13, color: context.textPrimary)),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedCategory = val);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Job Type *'),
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
                                  value: _selectedJobType,
                                  items: _jobTypes.map((type) {
                                    return DropdownMenuItem(
                                      value: type,
                                      child: Text(type, style: TextStyle(fontSize: 13, color: context.textPrimary)),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _selectedJobType = val);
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
                            _buildFieldLabel(context, 'Experience *'),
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
                                  value: _selectedExp,
                                  items: _experiences.map((exp) {
                                    return DropdownMenuItem(
                                      value: exp,
                                      child: Text(exp, style: TextStyle(fontSize: 13, color: context.textPrimary)),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _selectedExp = val);
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // 2. Location & Compensation
              _buildSectionCard(
                context,
                title: 'Location & Compensation',
                icon: Icons.payments_outlined,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Location *'),
                            TextFormField(
                              controller: _locationCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'City, State'),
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
                            _buildFieldLabel(context, 'Salary Range'),
                            TextFormField(
                              controller: _salaryCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'e.g. ₹30k - 45k / mo'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // 3. Description & Requirements
              _buildSectionCard(
                context,
                title: 'Job Description & Details',
                icon: Icons.fact_check_outlined,
                children: [
                  _buildFieldLabel(context, 'Job Summary / Description *'),
                  TextFormField(
                    controller: _descCtrl,
                    maxLines: 4,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'Describe the position, team structure, and primary objectives...'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter description' : null,
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Key Responsibilities (one per line)'),
                  TextFormField(
                    controller: _respCtrl,
                    maxLines: 3,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'Daily bookkeeping\nGST & TDS return filing\nMonthly MIS review'),
                  ),
                  const SizedBox(height: 14),

                  _buildFieldLabel(context, 'Candidate Requirements (one per line)'),
                  TextFormField(
                    controller: _reqCtrl,
                    maxLines: 3,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'B.Com / M.Com degree\n2+ years experience in manufacturing\nTally ERP & Excel proficiency'),
                  ),
                ],
              ),

              // 4. Recruiter / HR Contact
              _buildSectionCard(
                context,
                title: 'Recruiter Contact Details',
                icon: Icons.contact_phone_outlined,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildFieldLabel(context, 'Contact Person *'),
                            TextFormField(
                              controller: _personCtrl,
                              style: TextStyle(color: context.textPrimary),
                              decoration: _inputDecoration(context, hint: 'HR / Contact Name'),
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
                            _buildFieldLabel(context, 'Contact Phone *'),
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

                  _buildFieldLabel(context, 'HR Email (for candidate resumes)'),
                  TextFormField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(color: context.textPrimary),
                    decoration: _inputDecoration(context, hint: 'careers@company.com'),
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
                icon: const Icon(Icons.publish_rounded, size: 20),
                label: const Text(
                  'Post Vacancy to Community',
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
