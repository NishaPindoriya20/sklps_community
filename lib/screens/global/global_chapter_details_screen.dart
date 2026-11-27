import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';
import 'global_chapter_model.dart';

class GlobalChapterDetailsScreen extends StatefulWidget {
  final GlobalChapter chapter;

  const GlobalChapterDetailsScreen({super.key, required this.chapter});

  @override
  State<GlobalChapterDetailsScreen> createState() => _GlobalChapterDetailsScreenState();
}

class _GlobalChapterDetailsScreenState extends State<GlobalChapterDetailsScreen> {
  // Track expanded community indices; first community open by default
  final Set<int> _expandedIndices = {};

  @override
  Widget build(BuildContext context) {
    final communities = widget.chapter.effectiveCommunities;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. DETAILS BODY ====================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Amber Gold Chapter Hero Banner
                  // _buildChapterHeroBanner(context, communities.length),
                  // const SizedBox(height: 22),

                  // Expandable Communities & Committees Section
                  _buildCommunitiesSection(context, communities),
                  //const SizedBox(height: 26),

                  // Chapter Headquarters Contact Section
                  //_buildChapterContactSection(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== HEADER (CLEAN CURVED MAROON) ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
          child: SizedBox(
            height: 42,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Centered Screen Title
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48),
                    child: Text(
                      '${widget.chapter.countryName} Chapter',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
                      child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== CHAPTER HERO BANNER ====================
  Widget _buildChapterHeroBanner(BuildContext context, int communitiesCount) {
    final chapter = widget.chapter;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.accentYellow,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Identity Row
          Row(
            children: [
              // Code Badge
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: context.secondary, borderRadius: BorderRadius.circular(14)),
                child: Center(
                  child: Text(
                    chapter.countryCode,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.onSecondary),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Title and region tag
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SHREE SAMAJ · ${chapter.region.toUpperCase()}',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.primaryDark.withValues(alpha: 0.8)),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${chapter.countryName} Global Chapter',
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: context.primaryDark, fontFamily: 'serif'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 3 Stat Pills
          Row(
            children: [
              Expanded(
                child: _buildBannerStatPill(context, value: chapter.foundedYear.toString(), label: 'FOUNDED'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildBannerStatPill(context, value: _formatNumber(chapter.members), label: 'MEMBERS'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildBannerStatPill(context, value: '$communitiesCount Bodies', label: 'COMMUNITIES'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBannerStatPill(BuildContext context, {required String value, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold, color: context.primaryDark, fontFamily: 'serif'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: context.primaryDark.withValues(alpha: 0.8), letterSpacing: 0.4),
          ),
        ],
      ),
    );
  }

  // ==================== COMMUNITIES & COMMITTEES SECTION ====================
  Widget _buildCommunitiesSection(BuildContext context, List<ChapterCommunity> communities) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Communities & Committees',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                  ),
                  const SizedBox(height: 2),
                  Text('Tap any community to expand leadership & details', style: TextStyle(fontSize: 12, color: context.textSecondary)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: context.accentYellowBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.tertiary.withValues(alpha: 0.35)),
              ),
              child: Text(
                '${communities.length} Active',
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: context.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Expandable List of Communities
        ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: communities.length,
          separatorBuilder: (_, _) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final community = communities[index];
            final isExpanded = _expandedIndices.contains(index);
            return _buildExpandableCommunityTile(context, index, community, isExpanded);
          },
        ),
      ],
    );
  }

  // ==================== EXPANDABLE COMMUNITY TILE ====================
  Widget _buildExpandableCommunityTile(BuildContext context, int index, ChapterCommunity community, bool isExpanded) {
    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isExpanded ? context.primary.withValues(alpha: 0.35) : context.border, width: isExpanded ? 1.5 : 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isExpanded ? 0.06 : 0.03),
            blurRadius: isExpanded ? 10 : 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            // ==================== TILE HEADER (Tappable) ====================
            Material(
              color: isExpanded ? context.primary.withValues(alpha: 0.04) : Colors.transparent,
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (_expandedIndices.contains(index)) {
                      _expandedIndices.remove(index);
                    } else {
                      _expandedIndices.add(index);
                    }
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      // Icon Container
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(color: isExpanded ? context.primary : context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
                        child: Icon(community.icon, size: 24, color: isExpanded ? context.onPrimary : context.primary),
                      ),
                      const SizedBox(width: 14),

                      // Title & Badges
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    community.gujaratiName,
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(6)),
                                  child: Text(
                                    community.estYear,
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.accentYellow),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              community.name,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.primary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${community.categoryTag} · ${community.centerCity}',
                              style: TextStyle(fontSize: 11.5, color: context.textSecondary, fontWeight: FontWeight.w500),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),

                      // Animated Chevron
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(color: isExpanded ? context.primary.withValues(alpha: 0.1) : context.inputBg, shape: BoxShape.circle),
                        child: AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 240),
                          child: Icon(Icons.keyboard_arrow_down_rounded, color: isExpanded ? context.primary : context.textSecondary, size: 22),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ==================== EXPANDED BODY ====================
            if (isExpanded) ...[
              Divider(height: 1, color: context.border),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Official Portal Website Link (if present)
                    if (community.websiteUrl.isNotEmpty)
                      GestureDetector(
                        onTap: () => AppLauncherService.openWebUrl(context, community.websiteUrl, title: community.name),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: context.accentYellowBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: context.tertiary.withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.language_rounded, size: 20, color: context.primary),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Official Community Portal',
                                      style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: context.textSecondary),
                                    ),
                                    Text(
                                      community.websiteUrl.replaceAll('https://www.', '').replaceAll('https://', ''),
                                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: context.primary),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              // Container(
                              //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              //   decoration: BoxDecoration(color: context.primary, borderRadius: BorderRadius.circular(8)),
                              //   child: Row(
                              //     mainAxisSize: MainAxisSize.min,
                              //     children: [
                              //       Text(
                              //         'Visit',
                              //         style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: context.onPrimary),
                              //       ),
                              //       const SizedBox(width: 3),
                              //       Icon(Icons.open_in_new_rounded, size: 12, color: context.onPrimary),
                              //     ],
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ),

                    // Community Overview Card
                    _buildCommunityOverviewCard(context, community),
                    const SizedBox(height: 18),

                    // President / Leader Card
                    _buildPresidentCard(context, community.president),
                    const SizedBox(height: 18),

                    // Office Bearers Section
                    if (community.officeBearers.isNotEmpty) ...[_buildOfficeBearersSection(context, community.officeBearers), const SizedBox(height: 18)],

                    // Executive / Wing Groups (if present)
                    if (community.executiveGroups.isNotEmpty) _buildExecutiveGroupsSection(context, community.executiveGroups),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ==================== COMMUNITY OVERVIEW CARD ====================
  Widget _buildCommunityOverviewCard(BuildContext context, ChapterCommunity community) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Tag & Est Year Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                community.categoryTag.toUpperCase(),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.tertiary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: context.card,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: context.border),
                ),
                child: Text(
                  community.estYear,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.textSecondary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Community Names
          Text(
            community.gujaratiName,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
          ),
          const SizedBox(height: 2),
          Text(
            community.name,
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.primary),
          ),
          const SizedBox(height: 10),

          // Description
          Text(community.description, style: TextStyle(fontSize: 13, height: 1.45, color: context.textSecondary)),
          const SizedBox(height: 16),

          // 3-Column Stats Row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildMetricItem(context, value: _formatNumber(community.memberCount), label: 'MEMBERS', icon: Icons.people_outline_rounded),
                ),
                Container(width: 1, height: 32, color: context.border),
                Expanded(
                  child: _buildMetricItem(context, value: '${community.meetingsPerYear}/yr', label: 'MEETINGS', icon: Icons.calendar_today_outlined),
                ),
                Container(width: 1, height: 32, color: context.border),
                Expanded(
                  child: _buildMetricItem(context, value: '${community.initiativesCount}+', label: 'PROJECTS', icon: Icons.task_alt_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(BuildContext context, {required String value, required String label, required IconData icon}) {
    return Column(
      children: [
        Icon(icon, size: 16, color: context.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w600, color: context.textSecondary, letterSpacing: 0.3),
        ),
      ],
    );
  }

  // ==================== PRESIDENT / LEADER CARD ====================
  Widget _buildPresidentCard(BuildContext context, ChapterMember president) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: context.tertiary, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    president.avatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: context.accentYellowBg,
                      child: Icon(Icons.person, size: 28, color: context.primary),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Designation tag
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: context.errorBg, borderRadius: BorderRadius.circular(8)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.workspace_premium_rounded, size: 12, color: context.primary),
                          const SizedBox(width: 4),
                          Text(
                            president.designation.toUpperCase(),
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.6, color: context.primary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      president.name,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 12, color: context.textSecondary),
                        const SizedBox(width: 3),
                        Text(president.city, style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // 3 Action Buttons (Call, WhatsApp, Email)
          Row(
            children: [
              // Call
              Expanded(
                child: _buildActionButton(
                  context,
                  label: 'Call',
                  icon: Icons.phone,
                  bgColor: context.primary,
                  fgColor: context.onPrimary,
                  onTap: () => AppLauncherService.makePhoneCall(context, president.phone),
                ),
              ),
              const SizedBox(width: 8),

              // Chat
              Expanded(
                child: _buildActionButton(
                  context,
                  label: 'Chat',
                  icon: Icons.chat_bubble_rounded,
                  bgColor: context.card,
                  fgColor: context.textPrimary,
                  iconColor: context.brandWhatsApp,
                  borderColor: context.border,
                  onTap: () => AppLauncherService.openWhatsApp(context, president.phone),
                ),
              ),
              const SizedBox(width: 8),

              // Email
              Expanded(
                child: _buildActionButton(
                  context,
                  label: 'Email',
                  icon: Icons.email_outlined,
                  bgColor: context.card,
                  fgColor: context.textPrimary,
                  iconColor: context.primary,
                  borderColor: context.border,
                  onTap: () => AppLauncherService.sendEmail(context, president.email),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color bgColor,
    required Color fgColor,
    Color? iconColor,
    Color? borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: borderColor != null ? Border.all(color: borderColor) : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: iconColor ?? fgColor),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: fgColor),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== OFFICE BEARERS SECTION ====================
  Widget _buildOfficeBearersSection(BuildContext context, List<ChapterMember> officeBearers) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Office Bearers',
          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
        ),
        const SizedBox(height: 10),

        Container(
          decoration: BoxDecoration(
            color: context.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.border, width: 1),
          ),
          child: Column(
            children: List.generate(officeBearers.length, (idx) {
              final member = officeBearers[idx];
              final isLast = idx == officeBearers.length - 1;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    child: Row(
                      children: [
                        // Avatar
                        ClipOval(
                          child: SizedBox(
                            width: 42,
                            height: 42,
                            child: Image.network(
                              member.avatarUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: context.accentYellowBg,
                                child: Icon(Icons.person, size: 20, color: context.primary),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                member.name,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${member.designation} · ${member.city}',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.tertiary),
                              ),
                            ],
                          ),
                        ),

                        // Call Action
                        GestureDetector(
                          onTap: () => AppLauncherService.makePhoneCall(context, member.phone),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(color: context.errorBg, shape: BoxShape.circle),
                            child: Icon(Icons.phone, size: 16, color: context.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isLast) Divider(height: 1, color: context.border),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  // ==================== EXECUTIVE GROUPS SECTION ====================
  Widget _buildExecutiveGroupsSection(BuildContext context, Map<String, List<ChapterMember>> groups) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: groups.entries.map((entry) {
        final groupTitle = entry.key;
        final members = entry.value;

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                groupTitle,
                style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.primary),
              ),
              const SizedBox(height: 8),

              Container(
                decoration: BoxDecoration(
                  color: context.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.border),
                ),
                child: Column(
                  children: List.generate(members.length, (idx) {
                    final member = members[idx];
                    final isLast = idx == members.length - 1;

                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                          child: Row(
                            children: [
                              ClipOval(
                                child: SizedBox(
                                  width: 36,
                                  height: 36,
                                  child: Image.network(
                                    member.avatarUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Container(
                                      color: context.accentYellowBg,
                                      child: Icon(Icons.person, size: 18, color: context.primary),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      member.name,
                                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
                                    ),
                                    Text('${member.designation} (${member.city})', style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () => AppLauncherService.makePhoneCall(context, member.phone),
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: context.inputBg,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: context.border),
                                  ),
                                  child: Icon(Icons.phone, size: 14, color: context.primary),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!isLast) Divider(height: 1, color: context.border),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ==================== CHAPTER HEADQUARTERS CONTACT SECTION ====================
  Widget _buildChapterContactSection(BuildContext context) {
    final chapter = widget.chapter;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chapter Headquarters',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: context.border, width: 1),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Column(
            children: [
              // Email
              GestureDetector(
                onTap: () => AppLauncherService.sendEmail(context, chapter.email),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: context.errorBg, borderRadius: BorderRadius.circular(12)),
                      child: Icon(Icons.email_outlined, size: 20, color: context.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Email Address', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                          Text(
                            chapter.email,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.textPrimary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, size: 18, color: context.textSecondary),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Phone
              GestureDetector(
                onTap: () => AppLauncherService.makePhoneCall(context, chapter.phone),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(12)),
                      child: Icon(Icons.phone, size: 20, color: context.accentYellow),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Central Helpline', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                          Text(
                            chapter.phone,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.textPrimary),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, size: 18, color: context.textSecondary),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Address
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: context.errorBg, borderRadius: BorderRadius.circular(12)),
                    child: Icon(Icons.location_on, size: 20, color: context.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Secretariat / Center Address', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                        Text(chapter.address, style: TextStyle(fontSize: 13.5, color: context.textPrimary, height: 1.35)),
                      ],
                    ),
                  ),
                ],
              ),

              // Chapter Website (if present)
              if (chapter.websiteUrl.isNotEmpty) ...[
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () => AppLauncherService.openWebUrl(context, chapter.websiteUrl, title: '${chapter.countryName} Chapter'),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                        child: Icon(Icons.language_rounded, size: 20, color: context.primary),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Website', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                            Text(
                              chapter.websiteUrl,
                              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: context.primary),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.open_in_new_rounded, size: 16, color: context.primary),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _formatNumber(int count) {
    final str = count.toString();
    if (str.length > 3) {
      return '${str.substring(0, str.length - 3)},${str.substring(str.length - 3)}';
    }
    return str;
  }
}
