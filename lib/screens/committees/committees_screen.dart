import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';

class CommitteeTabItem {
  final String title;
  final String subtitle;
  final int memberCount;
  final IconData icon;

  const CommitteeTabItem({required this.title, required this.subtitle, required this.memberCount, required this.icon});
}

class CommitteeDetails {
  final String categoryTag;
  final String estYear;
  final String name;
  final String gujaratiName;
  final String websiteUrl;
  final String description;
  final int members;
  final int meetingsPerYear;
  final int projects;
  final OfficeBearer president;
  final List<OfficeBearer> officeBearers;
  final Map<String, List<ExecutiveMember>> executiveGroups;

  const CommitteeDetails({
    required this.categoryTag,
    required this.estYear,
    required this.name,
    required this.gujaratiName,
    required this.websiteUrl,
    required this.description,
    required this.members,
    required this.meetingsPerYear,
    required this.projects,
    required this.president,
    required this.officeBearers,
    required this.executiveGroups,
  });
}

class OfficeBearer {
  final String name;
  final String designation;
  final String location;
  final String term;
  final String phone;
  final String email;
  final String avatarUrl;

  const OfficeBearer({required this.name, required this.designation, required this.location, required this.term, required this.phone, required this.email, required this.avatarUrl});
}

class ExecutiveMember {
  final String name;
  final String role;
  final String city;
  final String phone;
  final String avatarUrl;

  const ExecutiveMember({required this.name, required this.role, required this.city, required this.phone, required this.avatarUrl});
}

class CommitteesScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const CommitteesScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<CommitteesScreen> createState() => _CommitteesScreenState();
}

class _CommitteesScreenState extends State<CommitteesScreen> {
  final Set<int> _expandedIndices = {};

  final List<CommitteeTabItem> _tabs = const [
    CommitteeTabItem(title: 'શ્રી કચ્છી લેવા પટેલ સમાજ', subtitle: 'Apex Mother Body', memberCount: 24, icon: Icons.account_balance_rounded),
    CommitteeTabItem(title: 'એજ્યુકેશન અને મેડિકલ ટ્રસ્ટ', subtitle: 'Education & Medical', memberCount: 18, icon: Icons.school_rounded),
    CommitteeTabItem(title: 'કચ્છી લેવા પટેલ યુવક સંઘ', subtitle: 'Youth Wing', memberCount: 21, icon: Icons.groups_rounded),
  ];

  final List<CommitteeDetails> _committeeData = const [
    // 1. SHREE KUTCHI LEVA PATEL SAMAJ - BHUJ
    CommitteeDetails(
      categoryTag: 'APEX MOTHER BODY',
      estYear: 'Est. 1965',
      name: 'Shree Kutchi Leva Patel Samaj - Bhuj',
      gujaratiName: 'શ્રી કચ્છી લેવા પટેલ સમાજ - ભુજ',
      websiteUrl: 'https://www.sklpsbhuj.com/leva-patel-samaj',
      description:
          'The apex mother organization and governing body of the global Kutchi Leva Patel community — coordinating 24 Chovisi village mandals, global chapters across UK, USA, Africa & UAE, Samaj Bhavan Bhuj, Navratri Mahotsav, and socio-economic welfare initiatives.',
      members: 24,
      meetingsPerYear: 12,
      projects: 18,
      president: OfficeBearer(
        name: 'Shri Haribhai Keshra Halai',
        designation: 'Pramukh (President)',
        location: 'Surajpar, Bhuj',
        term: 'SINCE 2010',
        phone: '+91 2832 250123',
        email: 'info@sklpsbhuj.com',
        avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
      ),
      officeBearers: [
        OfficeBearer(
          name: 'Shri Khimjibhai Harji Halai',
          designation: 'Vice President',
          location: 'Godpar',
          term: '2024-26',
          phone: '+91 2832 250123',
          email: 'vicepresident@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Rameshbhai R. Patel',
          designation: 'Hon. Secretary',
          location: 'Samtra',
          term: '2024-26',
          phone: '+91 2832 250123',
          email: 'secretary@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Meghjibhai Ramji Patel',
          designation: 'Treasurer',
          location: 'Sukhpar',
          term: '2024-26',
          phone: '+91 2832 250123',
          email: 'treasurer@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Veljibhai Karsan Vekariya',
          designation: 'Jt. Secretary',
          location: 'Mandvi',
          term: '2024-26',
          phone: '+91 2832 250123',
          email: 'jointsecretary@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      executiveGroups: {
        'CHOVISI VILLAGE COORDINATION': [
          ExecutiveMember(
            name: 'Shri Karsanbhai Harji Vekariya',
            role: 'Convenor',
            city: 'Baldiya',
            phone: '+91 98250 11001',
            avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Kanjibhai Jetha Hirani',
            role: 'Co-convenor',
            city: 'Mirzapar',
            phone: '+91 98250 11002',
            avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
          ),
        ],
        'GLOBAL NETWORK & WELFARE': [
          ExecutiveMember(
            name: 'Shri Jadvajibhai Shivji Hirani',
            role: 'Convenor',
            city: 'Madhapar',
            phone: '+91 98250 11003',
            avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Vaghjibhai Virji Patel',
            role: 'Member',
            city: 'Mirzapar',
            phone: '+91 98250 11004',
            avatarUrl: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
          ),
        ],
      },
    ),

    // 2. SHREE KUTCHI LEVA PATEL EDUCATION & MEDICAL TRUST
    CommitteeDetails(
      categoryTag: 'EDUCATION & MEDICAL TRUST',
      estYear: 'Est. 1991',
      name: 'Shree Kutchi Leva Patel Education & Medical Trust',
      gujaratiName: 'શ્રી કચ્છી લેવા પટેલ એજ્યુકેશન અને મેડિકલ ટ્રસ્ટ',
      websiteUrl: 'https://www.sklpsbhuj.com/eduction-trust',
      description:
          'Managing institutional educational and medical facilities in Kutch including Kanya Sanskardham, Leva Patel Kanya & Kumar Vidhyamandir, student hostels (chhatralays), Nursing Institute, MMPJ Hospital, and the super-specialty medical center in Bhuj.',
      members: 18,
      meetingsPerYear: 10,
      projects: 14,
      president: OfficeBearer(
        name: 'Shri Vinodbhai Devji Pindoriya',
        designation: 'Managing Trustee',
        location: 'Madhapar, Bhuj',
        term: '2024-26',
        phone: '+91 2832 250124',
        email: 'education@sklpsbhuj.com',
        avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
      ),
      officeBearers: [
        OfficeBearer(
          name: 'Shri Manjibhai Jadva Pindoriya',
          designation: 'Secretary',
          location: 'Samtra - Bhuj',
          term: '2024-26',
          phone: '+91 2832 250124',
          email: 'secretary.trust@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Shamjibhai Velji Pindoriya',
          designation: 'Joint Secretary',
          location: 'Naranpar - Ravri',
          term: '2024-26',
          phone: '+91 2832 250124',
          email: 'jtsecretary.trust@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Vinodbhai Jadavji Pindoriya',
          designation: 'Treasurer',
          location: 'Madhapar',
          term: '2024-26',
          phone: '+91 2832 250124',
          email: 'treasurer.trust@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Smt. Daxaben Arvind Pindoriya',
          designation: 'Trustee',
          location: 'Samtra',
          term: '2024-26',
          phone: '+91 2832 250124',
          email: 'daxaben@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      executiveGroups: {
        'CAMPUS & INSTITUTIONS': [
          ExecutiveMember(
            name: 'Shri Harjibhai Ramji Vekariya',
            role: 'Trustee',
            city: 'Naranpar - Pasayati',
            phone: '+91 98251 22001',
            avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Kishorbhai Valji Vekariya',
            role: 'Trustee',
            city: 'Vadasar - Bhuj',
            phone: '+91 98251 22002',
            avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
          ),
        ],
        'MEDICAL & HEALTHCARE': [
          ExecutiveMember(
            name: 'Dr. Pravin N. Joshi',
            role: 'Medical Superintendent',
            city: 'Bhuj',
            phone: '+91 2832 250125',
            avatarUrl: 'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Jignesh Patel',
            role: 'Hospital Administrator',
            city: 'Bhuj',
            phone: '+91 2832 250125',
            avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
          ),
        ],
      },
    ),

    // 3. SHREE KUTCHI LEVA PATEL YUVAK SANGH
    CommitteeDetails(
      categoryTag: 'YOUTH WING',
      estYear: 'Est. 1972',
      name: 'Shree Kutchi Leva Patel Yuvak Sangh',
      gujaratiName: 'શ્રી કચ્છી લેવા પટેલ યુવક સંઘ',
      websiteUrl: 'https://www.sklpsbhuj.com/yuvak-sang',
      description:
          'The dynamic youth wing of SKLPS — founded in 1972 to empower youth, publishing the prestigious "Kutchi Leva Patel Sandesh" magazine since 1975, organizing the Samaj Cricket League, Saraswati Sanman talent felicitations, blood donation drives, and career guidance.',
      members: 21,
      meetingsPerYear: 12,
      projects: 16,
      president: OfficeBearer(
        name: 'Shri Dineshbhai Govind Panchani',
        designation: 'Pramukh (President)',
        location: 'Kera, Bhuj',
        term: '2024-26',
        phone: '+91 98250 88990',
        email: 'yuvaksangh@sklpsbhuj.com',
        avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
      ),
      officeBearers: [
        OfficeBearer(
          name: 'Shri Gopalbhai Premji Gorasia',
          designation: 'Vice President',
          location: 'Baladiya',
          term: '2024-26',
          phone: '+91 98250 88991',
          email: 'gopal@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Rameshbhai Khimji Varsani',
          designation: 'Hon. Secretary (Mantri)',
          location: 'Sukhpar-Roha',
          term: '2024-26',
          phone: '+91 98250 88992',
          email: 'ramesh@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shrimati Kasturben Harish Gorasia',
          designation: 'Joint Secretary',
          location: 'Baladiya, Bhuj',
          term: '2024-26',
          phone: '+91 98250 88993',
          email: 'kastur@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
        ),
        OfficeBearer(
          name: 'Shri Nimeshbhai Keshra Varsani',
          designation: 'Treasurer',
          location: 'Mankuva',
          term: '2024-26',
          phone: '+91 98250 88994',
          email: 'nimesh@sklpsbhuj.com',
          avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
        ),
      ],
      executiveGroups: {
        'SPORTS & YOUTH CONCLAVE': [
          ExecutiveMember(
            name: 'Shri Hardik B. Patel',
            role: 'Sports Convenor',
            city: 'Bhuj',
            phone: '+91 98252 33001',
            avatarUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Bhavesh Varsani',
            role: 'Youth Coordinator',
            city: 'Baldiya',
            phone: '+91 98252 33002',
            avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
          ),
        ],
        'PUBLICATIONS & MEDIA (SANDESH)': [
          ExecutiveMember(
            name: 'Shri Rajesh Panchani',
            role: 'Chief Editor, Sandesh',
            city: 'Kera',
            phone: '+91 98252 33003',
            avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
          ),
          ExecutiveMember(
            name: 'Shri Chetan Halai',
            role: 'Digital Media Cell',
            city: 'Surajpar',
            phone: '+91 98252 33004',
            avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
          ),
        ],
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. ALL COMMITTEES AS EXPANDABLE TILES ====================
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: _committeeData.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final committee = _committeeData[index];
                final isExpanded = _expandedIndices.contains(index);
                return _buildExpandableCommitteeTile(context, index, committee, isExpanded);
              },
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Back Button, Centered Title
              SizedBox(
                height: 42,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Centered Title
                    Center(
                      child: Text(
                        'Samaj Committees',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                      ),
                    ),

                    // Back Button (shown only when showBackButton is true)
                    if (widget.showBackButton)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: widget.onBack ?? () => Navigator.pop(context),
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
            ],
          ),
        ),
      ),
    );
  }

  // ==================== EXPANDABLE COMMITTEE TILE ====================
  Widget _buildExpandableCommitteeTile(BuildContext context, int index, CommitteeDetails committee, bool isExpanded) {
    final tab = _tabs[index];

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
                        child: Icon(tab.icon, size: 24, color: isExpanded ? context.onPrimary : context.primary),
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
                                    committee.gujaratiName,
                                    style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(6)),
                                  child: Text(
                                    committee.estYear,
                                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.accentYellow),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              committee.name,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.primary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${committee.categoryTag} · ${committee.members} Members',
                              style: TextStyle(fontSize: 11.5, color: context.textSecondary, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),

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
                    // Official Website Portal Link (sklpsbhuj.com)
                    GestureDetector(
                      onTap: () => AppLauncherService.openWebUrl(context, committee.websiteUrl, title: committee.name),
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
                                    'Official Website Portal',
                                    style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: context.textSecondary),
                                  ),
                                  Text(
                                    committee.websiteUrl.replaceAll('https://www.', ''),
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

                    // Committee Overview Card
                    _buildCommitteeOverviewCard(context, committee),
                    const SizedBox(height: 20),

                    // Office Bearers Section
                    _buildOfficeBearersSection(context, committee),
                    const SizedBox(height: 20),

                    // Executive Members Section
                    _buildExecutiveMembersSection(context, committee),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ==================== COMMITTEE OVERVIEW CARD ====================
  Widget _buildCommitteeOverviewCard(BuildContext context, CommitteeDetails committee) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Tag Row: Category Tag & Est Year Pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                committee.categoryTag,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.tertiary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: context.bg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: context.border),
                ),
                child: Text(
                  committee.estYear,
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: context.textSecondary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Committee Title (Gujarati + English)
          Text(
            committee.gujaratiName,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
          ),
          const SizedBox(height: 3),
          Text(
            committee.name,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.primary),
          ),
          const SizedBox(height: 10),

          // Description
          Text(committee.description, style: TextStyle(fontSize: 13.5, height: 1.45, color: context.textSecondary)),
          const SizedBox(height: 18),

          // 3-Column Stats Container
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: context.bg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.border.withValues(alpha: 0.7)),
            ),
            child: Row(
              children: [
                _buildStatItem(context, count: committee.members.toString(), label: 'MEMBERS'),
                Container(width: 1, height: 32, color: context.border),
                _buildStatItem(context, count: committee.meetingsPerYear.toString(), label: 'MEETINGS / YR'),
                Container(width: 1, height: 32, color: context.border),
                _buildStatItem(context, count: committee.projects.toString(), label: 'PROJECTS'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, {required String count, required String label}) {
    return Expanded(
      child: Column(
        children: [
          Text(
            count,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.primary, fontFamily: 'serif'),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: context.textSecondary, letterSpacing: 0.5),
          ),
        ],
      ),
    );
  }

  // ==================== OFFICE BEARERS SECTION ====================
  Widget _buildOfficeBearersSection(BuildContext context, CommitteeDetails committee) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Office bearers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
            ),
            Text('5 office bearers', style: TextStyle(fontSize: 13, color: context.textSecondary)),
          ],
        ),
        const SizedBox(height: 14),

        // Featured President Card (Deep Maroon)
        _buildPresidentCard(context, committee.president),
        const SizedBox(height: 14),

        // 2x2 Grid of Other Office Bearers
        Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildOfficeBearerGridCard(context, committee.officeBearers[0])),
                const SizedBox(width: 12),
                Expanded(child: _buildOfficeBearerGridCard(context, committee.officeBearers[1])),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildOfficeBearerGridCard(context, committee.officeBearers[2])),
                const SizedBox(width: 12),
                Expanded(child: _buildOfficeBearerGridCard(context, committee.officeBearers[3])),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // Featured President Card
  Widget _buildPresidentCard(BuildContext context, OfficeBearer president) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar with gold border and crown badge
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: context.tertiary, width: 2.2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        president.avatarUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: context.accentYellowBg,
                          child: Icon(Icons.person, color: context.primary, size: 36),
                        ),
                      ),
                    ),
                  ),

                  // Gold Crown Badge
                  Positioned(
                    bottom: -8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: context.tertiary,
                        shape: BoxShape.circle,
                        border: Border.all(color: context.primary, width: 2),
                      ),
                      child: Icon(Icons.workspace_premium_rounded, size: 14, color: context.textPrimary),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRESIDENT · ${president.term}',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.tertiary),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      president.name,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 13, color: context.tertiary),
                        const SizedBox(width: 4),
                        Text(president.location, style: TextStyle(fontSize: 13, color: context.onPrimary.withValues(alpha: 0.9))),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 3 Action Buttons: Call, Chat, Email
          Row(
            children: [
              // Call
              Expanded(
                child: _buildPresidentActionButton(context, label: 'Call', icon: Icons.phone, isPrimaryWhite: true, onTap: () => AppLauncherService.makePhoneCall(context, president.phone)),
              ),
              const SizedBox(width: 8),

              // Chat
              Expanded(
                child: _buildPresidentActionButton(
                  context,
                  label: 'Chat',
                  icon: Icons.chat_bubble_rounded,
                  isPrimaryWhite: false,
                  onTap: () => AppLauncherService.openWhatsApp(context, president.phone),
                ),
              ),
              const SizedBox(width: 8),

              // Email
              Expanded(
                child: _buildPresidentActionButton(context, label: 'Email', icon: Icons.email_outlined, isPrimaryWhite: false, onTap: () => AppLauncherService.sendEmail(context, president.email)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPresidentActionButton(BuildContext context, {required String label, required IconData icon, required bool isPrimaryWhite, required VoidCallback onTap}) {
    return SizedBox(
      height: 38,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 14, color: isPrimaryWhite ? context.primary : context.onPrimary),
        label: Text(
          label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isPrimaryWhite ? context.primary : context.onPrimary),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimaryWhite ? context.card : Colors.white.withValues(alpha: 0.16),
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isPrimaryWhite ? BorderSide.none : BorderSide(color: Colors.white.withValues(alpha: 0.25)),
          ),
        ),
      ),
    );
  }

  // Office Bearer 2x2 Grid Card
  Widget _buildOfficeBearerGridCard(BuildContext context, OfficeBearer bearer) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Avatar and Call Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Avatar
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Image.network(
                    bearer.avatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: context.accentYellowBg,
                      child: Icon(Icons.person, size: 24, color: context.primary),
                    ),
                  ),
                ),
              ),

              // Circular Call button
              GestureDetector(
                onTap: () => AppLauncherService.makePhoneCall(context, bearer.phone),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(color: context.errorBg, shape: BoxShape.circle),
                  child: Icon(Icons.phone, size: 15, color: context.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Name
          Text(
            bearer.name,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),

          // Designation
          Text(
            bearer.designation,
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.tertiary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ==================== EXECUTIVE MEMBERS SECTION ====================
  Widget _buildExecutiveMembersSection(BuildContext context, CommitteeDetails committee) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Executive members',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
            ),
            GestureDetector(
              onTap: () => _showFeedback(context, 'Viewing all 24 executive members roster...'),
              child: Text(
                'View all',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Sub-categories list
        ...committee.executiveGroups.entries.map((entry) {
          final groupTitle = entry.key;
          final members = entry.value;

          if (members.isEmpty) return const SizedBox.shrink();

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Group Category Subtitle
                Text(
                  groupTitle,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: context.textSecondary),
                ),
                const SizedBox(height: 8),

                // Group Card
                Container(
                  decoration: BoxDecoration(
                    color: context.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: context.border, width: 1),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6, offset: const Offset(0, 2))],
                  ),
                  child: Column(
                    children: List.generate(members.length, (idx) {
                      final member = members[idx];
                      final isLast = idx == members.length - 1;

                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            child: Row(
                              children: [
                                // Circular Avatar
                                ClipOval(
                                  child: SizedBox(
                                    width: 44,
                                    height: 44,
                                    child: Image.network(
                                      member.avatarUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) => Container(
                                        color: context.accentYellowBg,
                                        child: Icon(Icons.person, size: 22, color: context.primary),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),

                                // Name & Role
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        member.name,
                                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary),
                                      ),
                                      const SizedBox(height: 2),
                                      Text('${member.role} · ${member.city}', style: TextStyle(fontSize: 13, color: context.textSecondary)),
                                    ],
                                  ),
                                ),

                                // Circular Call Action Button
                                GestureDetector(
                                  onTap: () => AppLauncherService.makePhoneCall(context, member.phone),
                                  child: Container(
                                    width: 38,
                                    height: 38,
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
            ),
          );
        }),
      ],
    );
  }

  void _showFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: context.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
