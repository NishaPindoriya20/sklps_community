import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import 'magazine_reader_screen.dart';

class MagazineItem {
  final String id;
  final String title;
  final String issueName;
  final String date;
  final String fileSize;
  final String year;
  final String description;
  final String coverType; // 'maroon', 'amber', 'dark'
  final String coverImageUrl;
  final bool isDownloaded;

  const MagazineItem({
    required this.id,
    required this.title,
    required this.issueName,
    required this.date,
    required this.fileSize,
    required this.year,
    required this.description,
    required this.coverType,
    this.coverImageUrl = '',
    this.isDownloaded = false,
  });

  MagazineItem copyWith({bool? isDownloaded}) {
    return MagazineItem(
      id: id,
      title: title,
      issueName: issueName,
      date: date,
      fileSize: fileSize,
      year: year,
      description: description,
      coverType: coverType,
      coverImageUrl: coverImageUrl,
      isDownloaded: isDownloaded ?? this.isDownloaded,
    );
  }
}

class MagazinesScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const MagazinesScreen({
    super.key,
    this.showBackButton = true,
    this.onBack,
  });

  @override
  State<MagazinesScreen> createState() => _MagazinesScreenState();
}

class _MagazinesScreenState extends State<MagazinesScreen> {
  String _selectedYear = '2025';

  final List<String> _years = const ['2025', '2024', '2023'];

  late List<MagazineItem> _magazines;

  @override
  void initState() {
    super.initState();
    _magazines = [
      const MagazineItem(
        id: 'mag_1',
        title: 'Samaj Sandesh – Diwali Edition',
        issueName: 'Diwali Special',
        date: 'Oct 2025',
        fileSize: 'PDF 8.2 MB',
        year: '2025',
        description: 'Festival greetings, member achievements and upcoming events.',
        coverType: 'maroon',
        coverImageUrl:
            'https://images.unsplash.com/photo-1609234656388-0ff363383899?auto=format&fit=crop&w=600&q=80',
        isDownloaded: false,
      ),
      const MagazineItem(
        id: 'mag_2',
        title: 'Samaj Sandesh – Summer Issue',
        issueName: 'Summer Issue',
        date: 'Jun 2025',
        fileSize: 'PDF 6.4 MB',
        year: '2025',
        description: 'Youth spotlight, education awards and health camp reports.',
        coverType: 'amber',
        coverImageUrl:
            'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=600&q=80',
        isDownloaded: true,
      ),
      const MagazineItem(
        id: 'mag_3',
        title: 'Samaj Sandesh – New Year',
        issueName: 'New Year',
        date: 'Jan 2025',
        fileSize: 'PDF 5.9 MB',
        year: '2025',
        description: 'Annual report, committee message and community calendar.',
        coverType: 'dark',
        coverImageUrl:
            'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=600&q=80',
        isDownloaded: false,
      ),
      const MagazineItem(
        id: 'mag_4',
        title: 'Samaj Sandesh – Annual Review 2024',
        issueName: 'Annual Issue',
        date: 'Dec 2024',
        fileSize: 'PDF 9.1 MB',
        year: '2024',
        description:
            'Comprehensive yearly financial audits, scholarship beneficiaries and global chapter milestones.',
        coverType: 'maroon',
        coverImageUrl:
            'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=600&q=80',
        isDownloaded: true,
      ),
      const MagazineItem(
        id: 'mag_5',
        title: 'Samaj Sandesh – Navratri Special 2024',
        issueName: 'Sharad Utsav',
        date: 'Oct 2024',
        fileSize: 'PDF 7.5 MB',
        year: '2024',
        description: 'Garba photo gallery, cultural contest winners and poetry.',
        coverType: 'amber',
        coverImageUrl:
            'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=600&q=80',
        isDownloaded: false,
      ),
      const MagazineItem(
        id: 'mag_6',
        title: 'Samaj Sandesh – Diamond Jubilee 2023',
        issueName: 'Jubilee Issue',
        date: 'Nov 2023',
        fileSize: 'PDF 12.4 MB',
        year: '2023',
        description:
            'Commemorating 60+ years of Samaj service, historical archives and pioneer tributes.',
        coverType: 'dark',
        coverImageUrl:
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=600&q=80',
        isDownloaded: true,
      ),
    ];
  }

  List<MagazineItem> get _filteredMagazines {
    return _magazines.where((m) => m.year == _selectedYear).toList();
  }

  void _previewMagazine(MagazineItem mag) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MagazineReaderScreen(magazine: mag),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredMagazines;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. YEAR FILTER PILLS ====================
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: _buildYearPills(context),
          ),

          // ==================== 3. 2-COLUMN GRID VIEW (IMAGE, TITLE, DATE ONLY) ====================
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      'No magazines found for $_selectedYear',
                      style: TextStyle(color: context.textSecondary, fontSize: 14),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.64, // Proportional book cover ratio
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final mag = filtered[index];
                      return _buildMagazineGridCard(context, mag);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==================== HEADER (CLEAN & CENTERED) ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: context.textPrimary.withValues(alpha: 0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          child: SizedBox(
            height: 42,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Centered Screen Title
                Center(
                  child: Text(
                    'Samaj Magazines',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: context.onPrimary,
                      fontFamily: 'serif',
                    ),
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
                        decoration: BoxDecoration(
                          color: context.onPrimary.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: context.onPrimary,
                          size: 20,
                        ),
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

  // ==================== YEAR FILTER PILLS ====================
  Widget _buildYearPills(BuildContext context) {
    return Row(
      children: _years.map((year) {
        final isSelected = _selectedYear == year;

        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedYear = year;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6.5),
              decoration: BoxDecoration(
                color: isSelected ? context.primary : context.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? context.primary : context.border,
                  width: 1,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: context.primary.withValues(alpha: 0.25),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                year,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? context.onPrimary : context.textPrimary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ==================== 2-COLUMN MAGAZINE GRID CARD ====================
  // ONLY Image, Title, and Date as requested
  Widget _buildMagazineGridCard(BuildContext context, MagazineItem mag) {
    return GestureDetector(
      onTap: () => _previewMagazine(mag),
      child: Container(
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: context.textPrimary.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. MAGAZINE COVER IMAGE (Dominant visual)
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (mag.coverImageUrl.isNotEmpty)
                      Image.network(
                        mag.coverImageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _buildFallbackCover(context, mag),
                      )
                    else
                      _buildFallbackCover(context, mag),

                    // Subtle top-right PDF badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: context.textPrimary.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.picture_as_pdf_rounded, size: 10, color: context.onPrimary),
                            const SizedBox(width: 3),
                            Text(
                              'PDF',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.bold,
                                color: context.onPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 2. ONLY TITLE AND DATE (As requested)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      mag.title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: context.textPrimary,
                        height: 1.25,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),

                    // Date
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 11,
                          color: context.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            mag.date,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: context.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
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

  // Fallback Cover Gradient Widget
  Widget _buildFallbackCover(BuildContext context, MagazineItem mag) {
    final List<Color> coverGradient = mag.coverType == 'amber'
        ? [context.tertiary, context.accentYellow]
        : mag.coverType == 'dark'
            ? [context.primaryDark, context.textPrimary]
            : [context.primaryLight, context.primaryDark];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: coverGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: context.tertiary, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  AppAssets.appLogo,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Samaj Sandesh',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: context.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
