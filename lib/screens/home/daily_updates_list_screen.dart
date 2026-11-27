import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';

/// Data model representing a Daily Update / Announcement / Notice
class DailyUpdateItem {
  final String id;
  final String category;
  final String time;
  final String title;
  final String description;
  final IconData icon;
  final String categoryType; // 'notice', 'seva', 'greetings', 'panchang', 'suvichar'
  final String? actionLabel;
  final String? actionType; // 'call', 'whatsapp', 'share'
  final String? actionTarget;

  const DailyUpdateItem({
    required this.id,
    required this.category,
    required this.time,
    required this.title,
    required this.description,
    required this.icon,
    required this.categoryType,
    this.actionLabel,
    this.actionType,
    this.actionTarget,
  });

  static final List<DailyUpdateItem> defaultUpdates = [
    const DailyUpdateItem(
      id: 'update-1',
      category: 'OFFICIAL NOTICE',
      categoryType: 'notice',
      time: '9:30 AM · Today',
      title: 'Samaj office closed on Friday for Sharad Purnima',
      description:
          'Please note that the central office at Samaj Bhavan, Bhuj and all zonal coordination centers will remain closed this Friday on account of Sharad Purnima celebrations. The emergency welfare and medical support helpline (+91 2832 250123) remains active 24x7 for urgent community assistance.',
      icon: Icons.campaign_rounded,
      actionLabel: 'Call Emergency Helpline',
      actionType: 'call',
      actionTarget: '+91 2832 250123',
    ),
    const DailyUpdateItem(
      id: 'update-2',
      category: 'SEVA & AROGYA',
      categoryType: 'seva',
      time: '8:15 AM · Today',
      title: 'Blood donation camp — 142 donors registered so far',
      description:
          'The mega blood donation drive organized by Yuva Mandal is ongoing at Samaj Vadi, Navrangpura. Over 142 community members have registered. O-ve and B+ve donors are urgently requested to participate. Free health check-up certificates and refreshments are provided.',
      icon: Icons.volunteer_activism_rounded,
      actionLabel: 'Message Seva Coordinator',
      actionType: 'whatsapp',
      actionTarget: '+91 98250 88990',
    ),
    const DailyUpdateItem(
      id: 'update-3',
      category: 'COMMUNITY GREETINGS',
      categoryType: 'greetings',
      time: 'Today',
      title: '12 members celebrate birthdays today',
      description:
          'Heartiest greetings and best wishes to the 12 esteemed community members celebrating their birthdays today! May Maa Umiya bless each member with abundant happiness, good health, and prosperous years ahead from the entire SKLPS family.',
      icon: Icons.cake_rounded,
      actionLabel: 'Share Birthday Greetings',
      actionType: 'whatsapp',
      actionTarget: '+91 98250 12345',
    ),
    const DailyUpdateItem(
      id: 'update-4',
      category: 'PANCHANG & TITHI',
      categoryType: 'panchang',
      time: 'Today',
      title: 'Aaso Sud Poonam (Sharad Purnima) Auspicious Muhurat',
      description:
          'Vikram Samvat 2080 · Aaso Sud Poonam. Purnima Tithi begins at 08:41 PM on 16 Oct and concludes at 05:54 PM on 17 Oct. Amrit Choghadiya: 07:30 AM to 09:00 AM; Shubh Choghadiya: 10:30 AM to 12:00 PM. Best timing for Lakshmi Pooja and Kheer Prasad.',
      icon: Icons.auto_awesome_rounded,
      actionLabel: 'Share Panchang',
      actionType: 'share',
    ),
    const DailyUpdateItem(
      id: 'update-5',
      category: 'OFFICIAL NOTICE',
      categoryType: 'notice',
      time: 'Yesterday',
      title: 'Higher Education Scholarship Application Window Open',
      description:
          'The Education Committee invites online applications for merit-cum-means scholarships for the academic year 2024-2025. Engineering, Medical, CA, and Overseas students can apply through the Samaj app or portal before 15 November 2024.',
      icon: Icons.school_rounded,
      actionLabel: 'Contact Education Committee',
      actionType: 'call',
      actionTarget: '+91 2832 250124',
    ),
    const DailyUpdateItem(
      id: 'update-6',
      category: 'SEVA & AROGYA',
      categoryType: 'seva',
      time: '14 Oct 2024',
      title: 'Quarterly Dialysis & Medical Aid Grants Disbursed',
      description:
          'A sum of ₹14.8 Lakhs has been credited directly to support 32 community members undergoing critical treatments including dialysis and cancer care. For any welfare assistance queries, contact the Arogya Samiti.',
      icon: Icons.favorite_rounded,
      actionLabel: 'Helpline: Arogya Samiti',
      actionType: 'call',
      actionTarget: '+91 2832 250125',
    ),
    const DailyUpdateItem(
      id: 'update-7',
      category: 'SUVICHAR (વિચાર)',
      categoryType: 'suvichar',
      time: '14 Oct 2024',
      title: 'વિચાર બિંદુ: સંપ, સહકાર અને સેવા',
      description:
          '“સંપ, સહકાર અને સેવા એ જ આપણી ખરી મૂડી છે. જે સમાજ પોતાના યુવાનોને યોગ્ય માર્ગદર્શન આપે છે અને વડીલોનું સન્માન જાળવે છે, તે સમાજ સદાય પ્રગતિના શિખરે પહોંચે છે.” — શ્રી કચ્છી લેવા પટેલ સમાજ.',
      icon: Icons.format_quote_rounded,
      actionLabel: 'Share Suvichar',
      actionType: 'share',
    ),
    const DailyUpdateItem(
      id: 'update-8',
      category: 'COMMUNITY GREETINGS',
      categoryType: 'greetings',
      time: '13 Oct 2024',
      title: 'Felicitation: Dr. Rajesh Patel Appointed Dean of Medicine',
      description:
          'Congratulations to Dr. Rajesh N. Patel (Mirzapar) for being appointed as the Dean of the Government Medical College. The entire community takes immense pride in his outstanding academic and clinical achievement.',
      icon: Icons.emoji_events_rounded,
      actionLabel: 'Send Congratulatory Note',
      actionType: 'whatsapp',
      actionTarget: '+91 98252 34567',
    ),
  ];
}

class DailyUpdatesListScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const DailyUpdatesListScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<DailyUpdatesListScreen> createState() => _DailyUpdatesListScreenState();
}

class _DailyUpdatesListScreenState extends State<DailyUpdatesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const ['All', 'Notice', 'Seva & Arogya', 'Greetings', 'Panchang', 'Suvichar'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _getCategoryColor(BuildContext context, String categoryType) {
    switch (categoryType) {
      case 'notice':
        return context.error;
      case 'seva':
        return context.success;
      case 'greetings':
        return context.accentYellow;
      case 'panchang':
        return context.tertiary;
      case 'suvichar':
        return context.primary;
      default:
        return context.primary;
    }
  }

  Color _getCategoryBgColor(BuildContext context, String categoryType) {
    switch (categoryType) {
      case 'notice':
        return context.errorBg;
      case 'seva':
        return context.successBg;
      case 'greetings':
        return context.accentYellowBg;
      case 'panchang':
        return context.accentYellowBg;
      case 'suvichar':
        return context.accentBlueBg;
      default:
        return context.inputBg;
    }
  }

  List<DailyUpdateItem> get _filteredUpdates {
    return DailyUpdateItem.defaultUpdates.where((item) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch = query.isEmpty || item.title.toLowerCase().contains(query) || item.description.toLowerCase().contains(query) || item.category.toLowerCase().contains(query);

      final matchesCategory =
          _selectedCategory == 'All' ||
          (_selectedCategory == 'Notice' && item.categoryType == 'notice') ||
          (_selectedCategory == 'Seva & Arogya' && item.categoryType == 'seva') ||
          (_selectedCategory == 'Greetings' && item.categoryType == 'greetings') ||
          (_selectedCategory == 'Panchang' && item.categoryType == 'panchang') ||
          (_selectedCategory == 'Suvichar' && item.categoryType == 'suvichar');

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _triggerAction(DailyUpdateItem item) {
    if (item.actionType == 'call' && item.actionTarget != null) {
      AppLauncherService.makePhoneCall(context, item.actionTarget!);
    } else if (item.actionType == 'whatsapp' && item.actionTarget != null) {
      AppLauncherService.openWhatsApp(context, item.actionTarget!);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sharing "${item.title}"...'),
          backgroundColor: context.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  void _openDetailModal(DailyUpdateItem item) {
    final catColor = _getCategoryColor(context, item.categoryType);
    final catBgColor = _getCategoryBgColor(context, item.categoryType);

    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: catBgColor, borderRadius: BorderRadius.circular(12)),
                    child: Icon(item.icon, color: catColor, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.category,
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: catColor),
                        ),
                        const SizedBox(height: 2),
                        Text(item.time, style: TextStyle(fontSize: 12, color: context.textSecondary)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                item.title,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.3),
              ),
              const SizedBox(height: 10),
              Text(item.description, style: TextStyle(fontSize: 14, height: 1.5, color: context.textSecondary)),
              if (item.actionLabel != null) ...[
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _triggerAction(item);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.primary,
                      foregroundColor: context.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(item.actionLabel!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final updates = _filteredUpdates;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. DATE BANNER & CATEGORY CHIPS ====================
          //_buildFilterSection(context),

          // ==================== 3. UPDATES LIST ====================
          Expanded(
            child: updates.isEmpty
                ? _buildEmptyState(context)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                    itemCount: updates.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _buildUpdateCard(context, updates[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==================== HEADER ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
          child: Column(
            children: [
              SizedBox(
                height: 42,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: Text(
                        'Daily Updates',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary),
                      ),
                    ),
                    if (widget.showBackButton)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: widget.onBack ?? () => Navigator.pop(context),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.16), shape: BoxShape.circle),
                            child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // // ==================== FILTER SECTION ====================
  // Widget _buildFilterSection(BuildContext context) {
  //   return Column(
  //     children: [
  //       // Date Banner
  //       Container(
  //         width: double.infinity,
  //         margin: const EdgeInsets.fromLTRB(18, 14, 18, 10),
  //         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  //         decoration: BoxDecoration(
  //           color: context.accentYellowBg,
  //           borderRadius: BorderRadius.circular(12),
  //           border: Border.all(color: context.tertiary.withValues(alpha: 0.3)),
  //         ),
  //         child: Row(
  //           children: [
  //             Icon(Icons.calendar_today_rounded, size: 18, color: context.primary),
  //             const SizedBox(width: 10),
  //             Expanded(
  //               child: Text(
  //                 'Wednesday, 16 October 2024 · Aaso Sud Poonam',
  //                 style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: context.textPrimary),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),

  //       // Horizontal Category Pills
  //       SizedBox(
  //         height: 38,
  //         child: ListView.separated(
  //           padding: const EdgeInsets.symmetric(horizontal: 18),
  //           scrollDirection: Axis.horizontal,
  //           itemCount: _categories.length,
  //           separatorBuilder: (_, _) => const SizedBox(width: 8),
  //           itemBuilder: (context, index) {
  //             final cat = _categories[index];
  //             final isSelected = _selectedCategory == cat;
  //             return GestureDetector(
  //               onTap: () => setState(() => _selectedCategory = cat),
  //               child: AnimatedContainer(
  //                 duration: const Duration(milliseconds: 200),
  //                 padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
  //                 decoration: BoxDecoration(
  //                   color: isSelected ? context.primary : context.card,
  //                   borderRadius: BorderRadius.circular(20),
  //                   border: Border.all(color: isSelected ? context.primary : context.border),
  //                 ),
  //                 child: Center(
  //                   child: Text(
  //                     cat,
  //                     style: TextStyle(fontSize: 12.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? context.onPrimary : context.textSecondary),
  //                   ),
  //                 ),
  //               ),
  //             );
  //           },
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // ==================== UPDATE CARD ====================
  Widget _buildUpdateCard(BuildContext context, DailyUpdateItem item) {
    final catColor = _getCategoryColor(context, item.categoryType);
    final catBgColor = _getCategoryBgColor(context, item.categoryType);

    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openDetailModal(item),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon Box
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: catBgColor, borderRadius: BorderRadius.circular(12)),
                  child: Icon(item.icon, color: catColor, size: 22),
                ),
                const SizedBox(width: 12),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(color: catBgColor, borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              item.category,
                              style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, letterSpacing: 0.5, color: catColor),
                            ),
                          ),
                          Text(item.time, style: TextStyle(fontSize: 11, color: context.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.title,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.3),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, height: 1.35, color: context.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios_rounded, size: 14, color: context.textSecondary.withValues(alpha: 0.5)),
              ],
            ),
          ),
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
              child: Icon(Icons.feed_outlined, size: 44, color: context.accentYellow),
            ),
            const SizedBox(height: 16),
            Text(
              'No updates found',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'Try adjusting your search terms or category filter.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: context.textSecondary),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _searchController.clear();
                  _searchQuery = '';
                  _selectedCategory = 'All';
                });
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset Filters'),
              style: TextButton.styleFrom(foregroundColor: context.primary),
            ),
          ],
        ),
      ),
    );
  }
}
