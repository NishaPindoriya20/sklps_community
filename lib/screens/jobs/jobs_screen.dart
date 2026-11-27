import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';

import '../../core/services/session_manager.dart';
import 'post_job_screen.dart';
import 'samaj_job_model.dart';

class JobsScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const JobsScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Active filters
  String _selectedJobType = 'All'; // All, Full-Time, Part-Time, Internship
  String _selectedCategory = 'All'; // All, Accounting, IT, Engineering, etc.
  String _selectedExperience = 'All'; // All, 0-1 yr, 1-3 yrs, 2-4 yrs, 5+ yrs

  // View Tab: 0 -> All Jobs, 1 -> Saved Jobs, 2 -> My Applications
  int _selectedViewTab = 0;

  // Filter lists
  final List<String> _jobTypes = const ['All', 'Full-Time', 'Part-Time', 'Internship'];

  final List<String> _categories = const ['All', 'Accounting & Finance', 'IT & Software', 'Manufacturing', 'Civil & Construction', 'Logistics & Supply Chain', 'Sales & Marketing', 'Healthcare'];

  final List<String> _experiences = const ['All', 'Freshers (0-1 yr)', '1-3 yrs', '2-4 yrs', '3-5 yrs', '5+ yrs'];

  late List<SamajJob> _allJobs;

  @override
  void initState() {
    super.initState();
    _allJobs = List.from(_initialJobs);
    SessionManager.savedJobsNotifier.addListener(_onSessionStateChanged);
    SessionManager.appliedJobsNotifier.addListener(_onSessionStateChanged);
  }

  void _onSessionStateChanged() {
    if (mounted) setState(() {});
  }

  // Authentic Samaj Job Listings (matching exact mockups)
  static const List<SamajJob> _initialJobs = [
    SamajJob(
      id: '1',
      title: 'Accounts Executive',
      company: 'Shah & Sons Pvt. Ltd.',
      jobType: 'Full-Time',
      location: 'Surat, Gujarat',
      experience: '2-4 yrs',
      salary: '₹25,000 – 35,000 / mo',
      description: 'We are looking for a diligent Accounts Executive to manage daily bookkeeping, GST and TDS filings, vendor reconciliation and monthly reports for our textile manufacturing unit.',
      postedAgo: 'Posted 2 days ago',
      category: 'Accounting & Finance',
      icon: Icons.apartment_rounded,
      responsibilities: [
        'Maintain daily journal entries and tally ledger postings.',
        'File monthly GST (GSTR-1, GSTR-3B) and TDS returns timely.',
        'Reconcile bank accounts, debtor statements, and vendor invoices.',
        'Prepare monthly MIS reports for the management board.',
      ],
      requirements: ['B.Com / M.Com or equivalent', '2+ years in accounting', 'Tally ERP and Excel proficiency'],
      skills: ['Tally', 'GST', 'Excel'],
      aboutCompany: 'Shah & Sons is a community-owned textile business established in 1985 with 120+ employees.',
      contactEmail: 'hr@shahsons.in',
      contactPhone: '+91 98250 12345',
      contactPerson: 'Hitesh Shah',
      recruiterAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
    ),
    SamajJob(
      id: '2',
      title: 'Flutter Developer',
      company: 'TechNova Solutions',
      jobType: 'Full-Time',
      location: 'Pune, Maharashtra',
      experience: '1-3 yrs',
      salary: '₹50,000 – 75,000 / mo',
      description: 'Build cross-platform mobile apps for clients across India and the Gulf.',
      postedAgo: 'Posted 4 days ago',
      category: 'IT & Software',
      icon: Icons.laptop_chromebook_rounded,
      responsibilities: [
        'Architect, build and maintain responsive Flutter applications for iOS & Android.',
        'Integrate REST APIs, WebSocket real-time feeds, and offline caching.',
        'Write testable, clean code following MVVM and Provider/Bloc patterns.',
        'Collaborate with UI/UX designers and QA testers in an agile sprint.',
      ],
      requirements: ['B.Tech / B.E. in CS / IT or MCA', '1-3 years Flutter & Dart experience', 'REST APIs & State Management expertise'],
      skills: ['Flutter', 'Dart', 'Firebase', 'REST APIs'],
      aboutCompany: 'TechNova Solutions delivers innovative digital cloud and mobile products to clients worldwide.',
      contactEmail: 'careers@technovasolutions.com',
      contactPhone: '+91 94280 88219',
      contactPerson: 'Meera Patel',
      recruiterAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=400&q=80',
    ),
    SamajJob(
      id: '3',
      title: 'Production Supervisor',
      company: 'Patel Agro & Spices Exports',
      jobType: 'Full-Time',
      location: 'Bhuj, Gujarat',
      experience: '3-5 yrs',
      salary: '₹35,000 – 45,000 / mo',
      description: 'Supervise spice cleaning, packaging line operations, and ensure high-standard export quality control.',
      postedAgo: 'Posted 1 day ago',
      category: 'Manufacturing',
      icon: Icons.factory_outlined,
      responsibilities: [
        'Oversee daily spice sorting, cleaning and automated packaging lines.',
        'Ensure rigorous adherence to FSSAI and international export standards.',
        'Coordinate shift manpower, raw material flow, and dispatch logs.',
      ],
      requirements: ['Diploma / Degree in Operations or Food Tech', '3+ years agro processing experience', 'Team leadership and plant management'],
      skills: ['Plant Operations', 'Quality Control', 'Safety', 'Inventory'],
      aboutCompany: 'Leading processors and exporters of premium Kutch cumin, mustard, and organic ground spices.',
      contactEmail: 'jobs@patelagro.com',
      contactPhone: '+91 98790 32155',
      contactPerson: 'Arvind Patel',
      recruiterAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
    ),
    SamajJob(
      id: '4',
      title: 'Civil Site Engineer',
      company: 'Swastik Infra & Construction',
      jobType: 'Full-Time',
      location: 'Ahmedabad, Gujarat',
      experience: '2-4 yrs',
      salary: '₹40,000 – 55,000 / mo',
      description: 'Lead on-site construction execution, quality audits, contractor supervision, and safety standards.',
      postedAgo: 'Posted 3 days ago',
      category: 'Civil & Construction',
      icon: Icons.engineering_outlined,
      responsibilities: [
        'Supervise daily RCC slab casting, masonry, and finishing works on site.',
        'Review architectural structural drawings and verify steel reinforcement.',
        'Certify subcontractor running measurement bills and material indenting.',
      ],
      requirements: ['B.E. / B.Tech or Diploma in Civil Engineering', '2+ years residential multi-storey experience', 'AutoCAD and measurement verification proficiency'],
      skills: ['AutoCAD', 'Site Execution', 'RCC Works', 'Billing'],
      aboutCompany: 'Modern residential apartments, commercial shopping centers, and eco-friendly construction services.',
      contactEmail: 'careers@swastikinfra.org',
      contactPhone: '+91 98242 11993',
      contactPerson: 'Hitesh Limbani',
    ),
    SamajJob(
      id: '5',
      title: 'Logistics Fleet Coordinator',
      company: 'Kutch Global Logistics',
      jobType: 'Full-Time',
      location: 'Gandhidham, Gujarat',
      experience: '1-3 yrs',
      salary: '₹28,000 – 38,000 / mo',
      description: 'Monitor heavy commercial truck movements, GPS telematics, driver rosters, and Mundra port container dispatch.',
      postedAgo: 'Posted 5 days ago',
      category: 'Logistics & Supply Chain',
      icon: Icons.local_shipping_outlined,
      responsibilities: ['Track trailer vehicles using GPS telematics portal and optimize transit times.', 'Coordinate loading/unloading slots with container freight stations (CFS).'],
      requirements: ['Graduate in any stream', '1+ years transport fleet coordination', 'Basic computer and GPS portal familiarity'],
      skills: ['Fleet Dispatch', 'GPS Tracking', 'CFS Port', 'E-Way Bill'],
      aboutCompany: 'Full container transport, customs clearing, and cold chain logistics directly from Mundra port.',
      contactEmail: 'hiring@kutchgloballogistics.com',
      contactPhone: '+91 99251 77340',
      contactPerson: 'Bhavesh Pokar',
    ),
    SamajJob(
      id: '6',
      title: 'Digital Marketing Intern',
      company: 'Divine Bandhani & Textiles',
      jobType: 'Internship',
      location: 'Mandvi, Gujarat',
      experience: 'Freshers (0-1 yr)',
      salary: '₹12,000 – 18,000 / mo',
      description: 'Manage social media campaigns, shoot product reels, and coordinate influencer collaborations for ethnic fashion.',
      postedAgo: 'Posted today',
      category: 'Sales & Marketing',
      icon: Icons.campaign_outlined,
      responsibilities: ['Create aesthetic Instagram reels, Pinterest pins, and product styling videos.', 'Engage with customer DM inquiries and drive e-commerce site traffic.'],
      requirements: ['Passion for ethnic wear fashion & visual content', 'Hands-on with Canva, CapCut, and Instagram tools', 'Good written Gujarati and Hindi'],
      skills: ['Social Media', 'Reels', 'Canva', 'Content Writing'],
      aboutCompany: 'Authentic hand-dyed Kutchi Bandhani, Ajrakh sarees, and traditional wedding apparel.',
      contactEmail: 'divinebandhani@gmail.com',
      contactPhone: '+91 94088 66120',
      contactPerson: 'Nayna Patel',
    ),
    SamajJob(
      id: '7',
      title: 'Part-Time Tally Accountant',
      company: 'Surat Diamond Trading Co.',
      jobType: 'Part-Time',
      location: 'Surat, Gujarat',
      experience: '2-4 yrs',
      salary: '₹15,000 – 22,000 / mo',
      description: 'Evening flexible shift (3 hours/day) for diamond rough purchase entries and jangad account maintenance.',
      postedAgo: 'Posted 1 week ago',
      category: 'Accounting & Finance',
      icon: Icons.receipt_long_rounded,
      responsibilities: ['Enter diamond purchase, sale and grading lot accounts in Tally.', 'Reconcile weekly broker commission statements and jangad receipts.'],
      requirements: ['Diamond industry accounting background', 'Tally ERP expertise', 'Available 6 PM - 9 PM weekdays'],
      skills: ['Tally ERP', 'Jangad Book', 'Diamond Lot Accounts'],
      aboutCompany: 'Specialist diamond rough sorting, polishing, and export house in Surat since 1996.',
      contactEmail: 'accounts@suratdiamond.co',
      contactPhone: '+91 98251 90022',
      contactPerson: 'Paresh Patel',
    ),
  ];

  @override
  void dispose() {
    SessionManager.savedJobsNotifier.removeListener(_onSessionStateChanged);
    SessionManager.appliedJobsNotifier.removeListener(_onSessionStateChanged);
    _searchController.dispose();
    super.dispose();
  }

  // Filtered job list computed from view tab, search query and filter chips
  List<SamajJob> get _filteredJobs {
    List<SamajJob> sourceList = _allJobs;
    if (_selectedViewTab == 1) {
      sourceList = _allJobs.where((j) => SessionManager.isJobSaved(j.id)).toList();
    } else if (_selectedViewTab == 2) {
      sourceList = _allJobs.where((j) => SessionManager.isJobApplied(j.id)).toList();
    }

    return sourceList.where((j) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          j.title.toLowerCase().contains(query) ||
          j.company.toLowerCase().contains(query) ||
          j.location.toLowerCase().contains(query) ||
          j.category.toLowerCase().contains(query) ||
          j.description.toLowerCase().contains(query);

      final matchesType = _selectedJobType == 'All' || j.jobType == _selectedJobType;

      final matchesCategory = _selectedCategory == 'All' || j.category == _selectedCategory;

      final matchesExperience = _selectedExperience == 'All' || j.experience == _selectedExperience;

      return matchesSearch && matchesType && matchesCategory && matchesExperience;
    }).toList();
  }

  bool get _hasActiveFilters => _selectedJobType != 'All' || _selectedCategory != 'All' || _selectedExperience != 'All' || _searchQuery.isNotEmpty;

  void _resetAllFilters() {
    setState(() {
      _selectedJobType = 'All';
      _selectedCategory = 'All';
      _selectedExperience = 'All';
      _searchQuery = '';
      _searchController.clear();
    });
  }

  void _toggleBookmark(String jobId) async {
    final isSaved = await SessionManager.toggleSavedJob(jobId);
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(isSaved ? 'Job saved to your bookmarks!' : 'Job removed from bookmarks'), backgroundColor: context.primary, duration: const Duration(seconds: 1)));
  }

  void _navigateToJobDetails(SamajJob job) {
    Navigator.pushNamed(context, AppRoutes.jobDetails, arguments: job);
  }

  @override
  Widget build(BuildContext context) {
    final jobs = _filteredJobs;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. TOP HEADER & SEARCH ====================
          _buildHeaderAndSearch(context),

          // ==================== VIEW SEGMENT TABS (All / Saved / Applied) ====================
          _buildViewSegmentTabs(context),

          // ==================== 4. JOB CARDS LIST ====================
          Expanded(
            child: jobs.isEmpty
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    children: [
                      if (_selectedViewTab == 0) _buildPostJobBanner(context),
                      const SizedBox(height: 16),
                      _buildEmptyState(context),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    itemCount: _selectedViewTab == 0 ? jobs.length + 1 : jobs.length,
                    itemBuilder: (context, index) {
                      if (_selectedViewTab == 0) {
                        if (index == 0) {
                          return _buildPostJobBanner(context);
                        }
                        final job = jobs[index - 1];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildJobCard(context, job),
                        );
                      }
                      final job = jobs[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildJobCard(context, job),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==================== TOP CTA BANNER: POST A JOB ====================
  Widget _buildPostJobBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.accentBlueBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.primary.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.work_outline_rounded, color: context.primary, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Hiring for your firm?',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: context.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Post vacancies & hire verified youth from community.',
                  style: TextStyle(
                    fontSize: 12,
                    color: context.textSecondary,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () => _openPostJobScreen(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: context.primary,
              foregroundColor: context.onPrimary,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              minimumSize: const Size(0, 36),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text(
              '+ Post Job',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== 1. TOP HEADER & SEARCH ====================
  Widget _buildHeaderAndSearch(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Back button, Centered Screen Title, Gold Tune Filter button
            SizedBox(
              height: 42,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Centered Title
                  Center(
                    child: Text(
                      'Job Opportunities',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary),
                    ),
                  ),

                  // Back Button (shown only when showBackButton is true)
                  if (widget.showBackButton)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          if (widget.onBack != null) {
                            widget.onBack!();
                          } else if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: context.surface.withValues(alpha: 0.16), shape: BoxShape.circle),
                          child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                        ),
                      ),
                    ),

                  // Gold Tune Filter Button (pinned right)
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => _openAdvancedFilterModal(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: context.tertiary, // Heritage Gold from logo
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 8, offset: const Offset(0, 2))],
                        ),
                        child: Icon(Icons.tune_rounded, color: context.textPrimary, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // White Search Bar
            Container(
              decoration: BoxDecoration(
                color: context.card,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 3))],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                style: TextStyle(fontSize: 15, color: context.textPrimary, fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                  hintText: 'Job title or company',
                  hintStyle: TextStyle(fontSize: 14.5, color: context.textHint),
                  prefixIcon: Icon(Icons.search_rounded, color: context.textSecondary, size: 22),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          color: context.textSecondary,
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== VIEW SEGMENT TABS (All / Saved / Applied) ====================
  Widget _buildViewSegmentTabs(BuildContext context) {
    final tabs = ['All Jobs', 'Saved (${SessionManager.savedJobIds.length})', 'Applied (${SessionManager.appliedJobIds.length})'];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 2),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.inputBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border),
      ),
      child: Row(
        children: List.generate(tabs.length, (idx) {
          final isSelected = _selectedViewTab == idx;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedViewTab = idx),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: isSelected ? context.primary : Colors.transparent, borderRadius: BorderRadius.circular(12)),
                child: Center(
                  child: Text(
                    tabs[idx],
                    style: TextStyle(fontSize: 12.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? context.onPrimary : context.textSecondary),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ==================== POST A JOB SCREEN ====================
  Future<void> _openPostJobScreen(BuildContext context) async {
    final newJob = await Navigator.push<SamajJob>(context, MaterialPageRoute(builder: (_) => const PostJobScreen()));
    if (newJob != null && mounted) {
      setState(() {
        _allJobs.insert(0, newJob);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('🎉 Job opening "${newJob.title}" posted successfully!'), backgroundColor: context.success, behavior: SnackBarBehavior.floating));
    }
  }

  Widget _buildFormFieldLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, {required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: context.textHint, fontSize: 13),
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
    );
  }

  // ==================== 2. HORIZONTAL FILTER CHIPS ====================
  Widget _buildFilterChipsRow(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            // "All" Pill
            _buildSelectionChip(context, label: 'All', isSelected: _selectedJobType == 'All' && _selectedCategory == 'All' && _selectedExperience == 'All', onTap: _resetAllFilters),
            const SizedBox(width: 8),

            // "Full-Time" Pill
            _buildSelectionChip(
              context,
              label: 'Full-Time',
              isSelected: _selectedJobType == 'Full-Time',
              onTap: () {
                setState(() {
                  _selectedJobType = _selectedJobType == 'Full-Time' ? 'All' : 'Full-Time';
                });
              },
            ),
            const SizedBox(width: 8),

            // "Part-Time" Pill
            _buildSelectionChip(
              context,
              label: 'Part-Time',
              isSelected: _selectedJobType == 'Part-Time',
              onTap: () {
                setState(() {
                  _selectedJobType = _selectedJobType == 'Part-Time' ? 'All' : 'Part-Time';
                });
              },
            ),
            const SizedBox(width: 8),

            // "Internship" Pill
            _buildSelectionChip(
              context,
              label: 'Internship',
              isSelected: _selectedJobType == 'Internship',
              onTap: () {
                setState(() {
                  _selectedJobType = _selectedJobType == 'Internship' ? 'All' : 'Internship';
                });
              },
            ),
            const SizedBox(width: 8),

            // "Category ⌵" Dropdown Chip
            _buildDropdownChip(context, label: _selectedCategory == 'All' ? 'Category' : _selectedCategory, isActive: _selectedCategory != 'All', onTap: () => _openCategoryFilterSheet(context)),
            const SizedBox(width: 8),

            // "Experience ⌵" Dropdown Chip
            _buildDropdownChip(
              context,
              label: _selectedExperience == 'All' ? 'Experience' : _selectedExperience,
              isActive: _selectedExperience != 'All',
              onTap: () => _openExperienceFilterSheet(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionChip(BuildContext context, {required String label, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.primary : context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? context.primary : context.border),
          boxShadow: [if (isSelected) BoxShadow(color: context.primary.withValues(alpha: 0.25), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: isSelected ? context.onPrimary : context.textPrimary),
        ),
      ),
    );
  }

  Widget _buildDropdownChip(BuildContext context, {required String label, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? context.accentYellowBg : context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isActive ? context.accentYellow : context.border, width: isActive ? 1.5 : 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 13, fontWeight: isActive ? FontWeight.bold : FontWeight.w500, color: context.textPrimary),
            ),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: isActive ? context.textPrimary : context.textSecondary),
          ],
        ),
      ),
    );
  }

  // ==================== 4. JOB CARD ====================
  Widget _buildJobCard(BuildContext context, SamajJob job) {
    final isBookmarked = SessionManager.isJobSaved(job.id);
    final isApplied = SessionManager.isJobApplied(job.id);

    return GestureDetector(
      onTap: () => _navigateToJobDetails(job),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.border),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Square Icon + Title & Company + Bookmark Icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Company Icon Container (Gold tint + Maroon icon)
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(16)),
                  child: Icon(job.icon, color: context.primary, size: 26),
                ),
                const SizedBox(width: 14),

                // Title & Company
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.title,
                        style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                      ),
                      const SizedBox(height: 3),
                      Text(job.company, style: TextStyle(fontSize: 13.5, color: context.textSecondary)),
                    ],
                  ),
                ),

                // Bookmark Icon Button
                GestureDetector(
                  onTap: () => _toggleBookmark(job.id),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4.0),
                    child: Icon(isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: isBookmarked ? context.primary : context.textSecondary, size: 22),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Tag Pills Row: Full-Time, Location, Experience
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (isApplied)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: context.successBg, borderRadius: BorderRadius.circular(20)),
                    child: Text(
                      'Applied ✓',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: context.success),
                    ),
                  ),

                // Job Type Tag (Soft Gold)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    job.jobType,
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: context.accentYellow),
                  ),
                ),

                // Location Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.inputBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: context.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on, size: 13, color: context.textSecondary),
                      const SizedBox(width: 3),
                      Text(job.location, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                    ],
                  ),
                ),

                // Experience Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.inputBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: context.border),
                  ),
                  child: Text(job.experience, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Job Description
            Text(job.description, style: TextStyle(fontSize: 13.5, height: 1.45, color: context.textSecondary)),

            const SizedBox(height: 16),

            // Bottom Row: Posted Ago + View Job Link
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Posted ago
                Row(
                  children: [
                    Icon(Icons.access_time_rounded, size: 14, color: context.textSecondary),
                    const SizedBox(width: 5),
                    Text(job.postedAgo, style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                  ],
                ),

                // "View Job →" Link Button
                GestureDetector(
                  onTap: () => _navigateToJobDetails(job),
                  child: Row(
                    children: [
                      Text(
                        'View Job',
                        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.primary),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward_rounded, size: 15, color: context.primary),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== EMPTY STATE ====================
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: context.accentYellowBg, shape: BoxShape.circle),
              child: Icon(Icons.work_off_rounded, size: 46, color: context.accentYellow),
            ),
            const SizedBox(height: 18),
            Text(
              'No jobs found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your keywords, job type, or experience filter.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: context.textSecondary),
            ),
            const SizedBox(height: 18),
            TextButton.icon(
              onPressed: _resetAllFilters,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset All Filters'),
              style: TextButton.styleFrom(foregroundColor: context.primary),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== FILTER SHEETS ====================
  void _openCategoryFilterSheet(BuildContext context) {
    _showSingleSelectionSheet(
      context,
      title: 'Filter by Job Category',
      options: _categories,
      selectedValue: _selectedCategory,
      onSelected: (val) {
        setState(() {
          _selectedCategory = val;
        });
      },
    );
  }

  void _openExperienceFilterSheet(BuildContext context) {
    _showSingleSelectionSheet(
      context,
      title: 'Filter by Experience',
      options: _experiences,
      selectedValue: _selectedExperience,
      onSelected: (val) {
        setState(() {
          _selectedExperience = val;
        });
      },
    );
  }

  void _showSingleSelectionSheet(BuildContext context, {required String title, required List<String> options, required String selectedValue, required ValueChanged<String> onSelected}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (context, idx) {
                      final item = options[idx];
                      final isSelected = item == selectedValue;
                      return Material(
                        type: MaterialType.transparency,
                        child: ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            item,
                            style: TextStyle(fontSize: 15, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.primary : context.textPrimary),
                          ),
                          trailing: isSelected ? Icon(Icons.check_circle, color: context.primary) : null,
                          onTap: () {
                            onSelected(item);
                            Navigator.pop(ctx);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================== ADVANCED FILTER MODAL (GOLD TUNE BUTTON) ====================
  void _openAdvancedFilterModal(BuildContext context) {
    String tempType = _selectedJobType;
    String tempCategory = _selectedCategory;
    String tempExp = _selectedExperience;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Filter Opportunities',
                        style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                      ),
                      TextButton(
                        onPressed: () {
                          setModalState(() {
                            tempType = 'All';
                            tempCategory = 'All';
                            tempExp = 'All';
                          });
                        },
                        child: Text(
                          'Reset',
                          style: TextStyle(color: context.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Job Type
                  _buildDropdown(
                    context,
                    label: 'Employment Type',
                    value: tempType,
                    items: _jobTypes,
                    onChanged: (val) {
                      if (val != null) setModalState(() => tempType = val);
                    },
                  ),
                  const SizedBox(height: 12),

                  // Category
                  _buildDropdown(
                    context,
                    label: 'Job Category',
                    value: tempCategory,
                    items: _categories,
                    onChanged: (val) {
                      if (val != null) setModalState(() => tempCategory = val);
                    },
                  ),
                  const SizedBox(height: 12),

                  // Experience
                  _buildDropdown(
                    context,
                    label: 'Experience Level',
                    value: tempExp,
                    items: _experiences,
                    onChanged: (val) {
                      if (val != null) setModalState(() => tempExp = val);
                    },
                  ),

                  const SizedBox(height: 24),

                  // Apply Button
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedJobType = tempType;
                        _selectedCategory = tempCategory;
                        _selectedExperience = tempExp;
                      });
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.primary,
                      foregroundColor: context.onPrimary,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text('Apply Filters', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDropdown(BuildContext context, {required String label, required String value, required List<String> items, required ValueChanged<String?> onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
        ),
        const SizedBox(height: 4),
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
              value: value,
              items: items.map((opt) {
                return DropdownMenuItem<String>(
                  value: opt,
                  child: Text(opt, style: TextStyle(fontSize: 14, color: context.textPrimary)),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
