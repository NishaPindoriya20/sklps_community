import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';
import 'magazines_screen.dart';

enum ReaderThemeMode { cream, sepia, dark }

class MagazineReaderScreen extends StatefulWidget {
  final MagazineItem magazine;

  const MagazineReaderScreen({super.key, required this.magazine});

  @override
  State<MagazineReaderScreen> createState() => _MagazineReaderScreenState();
}

class _MagazineReaderScreenState extends State<MagazineReaderScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 6;
  ReaderThemeMode _themeMode = ReaderThemeMode.cream;
  bool _showControls = true;
  late bool _isDownloaded;
  bool _isDownloading = false;

  @override
  void initState() {
    super.initState();
    _isDownloaded = widget.magazine.isDownloaded;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _downloadMagazine() async {
    if (_isDownloading) return;
    if (_isDownloaded) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: context.textPrimary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: context.tertiary, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text('${widget.magazine.title} is already saved for offline reading.', style: TextStyle(color: context.onPrimary, fontSize: 13)),
              ),
            ],
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      _isDownloading = true;
    });

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;

    setState(() {
      _isDownloading = false;
      _isDownloaded = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: context.textPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            Icon(Icons.download_done_rounded, color: context.tertiary, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Download Complete!',
                    style: TextStyle(color: context.tertiary, fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  Text('${widget.magazine.title} (${widget.magazine.fileSize}) is saved for offline reading.', style: TextStyle(color: context.onPrimary, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _cycleTheme() {
    setState(() {
      switch (_themeMode) {
        case ReaderThemeMode.cream:
          _themeMode = ReaderThemeMode.sepia;
          break;
        case ReaderThemeMode.sepia:
          _themeMode = ReaderThemeMode.dark;
          break;
        case ReaderThemeMode.dark:
          _themeMode = ReaderThemeMode.cream;
          break;
      }
    });
  }

  Color _getPageBg(BuildContext context) {
    switch (_themeMode) {
      case ReaderThemeMode.cream:
        return context.bg;
      case ReaderThemeMode.sepia:
        return context.card;
      case ReaderThemeMode.dark:
        return context.textPrimary;
    }
  }

  Color _getPageTextColor(BuildContext context) {
    switch (_themeMode) {
      case ReaderThemeMode.cream:
        return context.textPrimary;
      case ReaderThemeMode.sepia:
        return context.textPrimary;
      case ReaderThemeMode.dark:
        return context.bg;
    }
  }

  Color _getPageSecondaryColor(BuildContext context) {
    switch (_themeMode) {
      case ReaderThemeMode.cream:
        return context.textSecondary;
      case ReaderThemeMode.sepia:
        return context.textSecondary;
      case ReaderThemeMode.dark:
        return context.border;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pageBg = _getPageBg(context);
    final pageText = _getPageTextColor(context);
    final pageSubText = _getPageSecondaryColor(context);
    final topInset = MediaQuery.of(context).padding.top;
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: context.bg,
      body: Stack(
        children: [
          // 1. Interactive Page Viewer with Zoom Support
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _showControls = !_showControls;
                });
              },
              child: AnimatedPadding(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: EdgeInsets.only(top: _showControls ? topInset + 68 : (topInset > 0 ? topInset : 16), bottom: _showControls ? bottomInset + 92 : (bottomInset > 0 ? bottomInset : 16)),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _totalPages,
                  onPageChanged: (idx) {
                    setState(() {
                      _currentPage = idx;
                    });
                  },
                  itemBuilder: (ctx, index) {
                    return InteractiveViewer(
                      minScale: 1.0,
                      maxScale: 3.5,
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          constraints: const BoxConstraints(maxWidth: 480),
                          decoration: BoxDecoration(
                            color: pageBg,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: context.textPrimary.withValues(alpha: 0.12), blurRadius: 18, offset: const Offset(0, 6))],
                            border: Border.all(color: context.border, width: 1),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(22.0),
                                child: _buildPageContent(index, pageBg: pageBg, pageText: pageText, pageSubText: pageSubText),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // 2. Top Curved Maroon Header (Covers Mobile Notch like other screens)
          if (_showControls) Positioned(top: 0, left: 0, right: 0, child: _buildHeader(context)),

          // 3. Modern Floating Bottom Reader Control Dock
          if (_showControls) Positioned(bottom: bottomInset + 18, left: 16, right: 16, child: _buildBottomDock(context)),
        ],
      ),
    );
  }

  // ==================== HEADER (COVERS MOBILE NOTCH LIKE OTHER SCREENS) ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(26), bottomRight: Radius.circular(26)),
        boxShadow: [BoxShadow(color: context.textPrimary.withValues(alpha: 0.16), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 18),
          child: Row(
            children: [
              // Circular Back Button matching other screens
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.16), shape: BoxShape.circle),
                  child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                ),
              ),
              const SizedBox(width: 10),

              // Title and Issue Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.magazine.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: context.onPrimary, fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '${widget.magazine.date} · ${widget.magazine.fileSize}',
                      style: TextStyle(color: context.tertiary, fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              // Download Button
              GestureDetector(
                onTap: _downloadMagazine,
                child: Container(
                  width: 36,
                  height: 36,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(color: _isDownloaded ? context.tertiary.withValues(alpha: 0.25) : context.onPrimary.withValues(alpha: 0.16), shape: BoxShape.circle),
                  child: _isDownloading
                      ? Center(
                          child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(context.tertiary))),
                        )
                      : Icon(_isDownloaded ? Icons.download_done_rounded : Icons.file_download_outlined, color: _isDownloaded ? context.tertiary : context.onPrimary, size: 19),
                ),
              ),

              // // Theme Mode Button
              // GestureDetector(
              //   onTap: _cycleTheme,
              //   child: Container(
              //     width: 36,
              //     height: 36,
              //     margin: const EdgeInsets.symmetric(horizontal: 3),
              //     decoration: BoxDecoration(
              //       color: context.onPrimary.withValues(alpha: 0.16),
              //       shape: BoxShape.circle,
              //     ),
              //     child: Icon(
              //       Icons.palette_outlined,
              //       color: context.onPrimary,
              //       size: 19,
              //     ),
              //   ),
              // ),

              // Share Button
              GestureDetector(
                onTap: () {
                  AppLauncherService.openWebUrl(context, 'https://sklps.org/magazines/${widget.magazine.id}', title: 'Share ${widget.magazine.title}');
                },
                child: Container(
                  width: 36,
                  height: 36,
                  margin: const EdgeInsets.only(left: 3),
                  decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.16), shape: BoxShape.circle),
                  child: Icon(Icons.share_outlined, color: context.onPrimary, size: 19),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== MODERN FLOATING BOTTOM DOCK ====================
  Widget _buildBottomDock(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 440),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: context.primary,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: context.onPrimary.withValues(alpha: 0.14), width: 1),
          boxShadow: [BoxShadow(color: context.textPrimary.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Progress bar & page completion indicator
            Row(
              children: [
                Text(
                  'Page ${_currentPage + 1} of $_totalPages',
                  style: TextStyle(color: context.onPrimary, fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: context.tertiary.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '${((_currentPage + 1) / _totalPages * 100).round()}% Completed',
                    style: TextStyle(color: context.tertiary, fontSize: 10.5, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: (_currentPage + 1) / _totalPages,
                minHeight: 3.5,
                backgroundColor: context.onPrimary.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation<Color>(context.tertiary),
              ),
            ),
            const SizedBox(height: 12),
            // Interactive Page Jump Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Previous Page Button
                GestureDetector(
                  onTap: _currentPage > 0 ? _previousPage : null,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: _currentPage > 0 ? context.onPrimary.withValues(alpha: 0.16) : context.onPrimary.withValues(alpha: 0.05), shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back_ios_new_rounded, color: _currentPage > 0 ? context.onPrimary : context.onPrimary.withValues(alpha: 0.3), size: 14),
                  ),
                ),

                // Interactive Page Chips
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_totalPages, (i) {
                    final isSelected = i == _currentPage;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(i, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.symmetric(horizontal: isSelected ? 12 : 9, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSelected ? context.tertiary : context.onPrimary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                            border: isSelected ? Border.all(color: context.tertiary, width: 1) : null,
                          ),
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(color: isSelected ? context.primary : context.onPrimary.withValues(alpha: 0.8), fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                // Next Page Button
                GestureDetector(
                  onTap: _currentPage < _totalPages - 1 ? _nextPage : null,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: _currentPage < _totalPages - 1 ? context.onPrimary.withValues(alpha: 0.16) : context.onPrimary.withValues(alpha: 0.05), shape: BoxShape.circle),
                    child: Icon(Icons.arrow_forward_ios_rounded, color: _currentPage < _totalPages - 1 ? context.onPrimary : context.onPrimary.withValues(alpha: 0.3), size: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(int index, {required Color pageBg, required Color pageText, required Color pageSubText}) {
    switch (index) {
      case 0:
        return _buildCoverPage(pageText, pageSubText);
      case 1:
        return _buildEditorialPage(pageText, pageSubText);
      case 2:
        return _buildSpotlightPage(pageText, pageSubText);
      case 3:
        return _buildEducationPage(pageText, pageSubText);
      case 4:
        return _buildGlobalChaptersPage(pageText, pageSubText);
      case 5:
      default:
        return _buildBackCoverPage(pageText, pageSubText);
    }
  }

  // Page 1: Cover Page
  Widget _buildCoverPage(Color pageText, Color pageSubText) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.tertiary, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        children: [
          Text(
            '॥ શ્રી ઉમિયા માતાયૈ નમઃ ॥',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'શ્રી કચ્છ લેવા પટેલ સમાજ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: pageText),
          ),
          Text(
            'SHREE KUTCH LEVA PATEL SAMAJ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w700, color: pageSubText),
          ),
          const Divider(height: 32),
          Container(
            width: 76,
            height: 76,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: context.tertiary, width: 2),
              boxShadow: [
                BoxShadow(
                  color: context.primary.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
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
          const SizedBox(height: 20),
          Text(
            'સમાજ સંદેશ',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, fontFamily: 'serif', color: context.primary),
          ),
          Text(
            'SAMAJ SANDESH MONTHLY',
            style: TextStyle(fontSize: 11, letterSpacing: 2.0, fontWeight: FontWeight.w800, color: context.tertiary),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(color: context.tertiary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
            child: Text(
              '${widget.magazine.issueName} · ${widget.magazine.date}',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.tertiary),
            ),
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=600&q=80',
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 140,
                color: context.primary.withValues(alpha: 0.1),
                child: Icon(Icons.image, color: context.primary),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            widget.magazine.description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, height: 1.5, fontStyle: FontStyle.italic, color: pageText),
          ),
        ],
      ),
    );
  }

  // Page 2: Editorial & Table of Contents
  Widget _buildEditorialPage(Color pageText, Color pageSubText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'EDITORIAL MESSAGE',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: context.primary),
            ),
            Text('PAGE 02', style: TextStyle(fontSize: 11, color: pageSubText)),
          ],
        ),
        const Divider(height: 20),
        Text(
          'સંપાદકીય – પ્રગતિ અને એકતાનો પંથ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: pageText),
        ),
        const SizedBox(height: 12),
        Text(
          'આપણા સમાજની અવિરત પ્રગતિ, નવી પેઢીનું શિક્ષણ અને વૈશ્વિક સ્તરે આપણા ભાઈ-બહેનોની સિદ્ધિઓ આપણા માટે ગૌરવપૂર્ણ છે. ડિજિટલ ટેક્નોલોજીના માધ્યમથી આપણો સમગ્ર કચ્છ લેવા પટેલ સમાજ એક પરિવાર તરીકે વધુ નજીક આવ્યો છે.',
          style: TextStyle(fontSize: 13, height: 1.6, color: pageText),
        ),
        const SizedBox(height: 12),
        Text(
          'સમાજ સંદેશના આ અંકમાં આપને શિક્ષણ સન્માન સમારોહ, વિદેશી ચેપ્ટર્સની નવી પ્રવૃત્તિઓ અને યુવા સ્પોર્ટ્સ લીગની વિસ્તૃત ઝાંખી જોવા મળશે. આપ સૌના રચનાત્મક સૂચનો હંમેશા આવકાર્ય છે.',
          style: TextStyle(fontSize: 13, height: 1.6, color: pageText),
        ),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerRight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'શ્રી રમેશભાઈ પટેલ',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: pageText),
              ),
              Text('પ્રમુખશ્રી, કેન્દ્રીય કારોબારી સમિતિ', style: TextStyle(fontSize: 11, color: pageSubText)),
            ],
          ),
        ),
        const Divider(height: 28),
        Text(
          'TABLE OF CONTENTS',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0, color: context.tertiary),
        ),
        const SizedBox(height: 10),
        _buildTocRow('03', 'Community Spotlight: Annual Mahotsav', pageText, pageSubText),
        _buildTocRow('04', 'Education Awards & Merit Scholarship Roll', pageText, pageSubText),
        _buildTocRow('05', 'Global Chapters: USA, UK, Africa & Gulf', pageText, pageSubText),
        _buildTocRow('06', 'Welfare Schemes, Matrimonial & Directory', pageText, pageSubText),
      ],
    );
  }

  Widget _buildTocRow(String page, String title, Color pageText, Color pageSubText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(
              page,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: context.primary),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: pageText),
            ),
          ),
        ],
      ),
    );
  }

  // Page 3: Spotlight
  Widget _buildSpotlightPage(Color pageText, Color pageSubText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'SPECIAL FEATURE',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: context.primary),
            ),
            Text('PAGE 03', style: TextStyle(fontSize: 11, color: pageSubText)),
          ],
        ),
        const Divider(height: 20),
        Text(
          'Annual Samaj Mahotsav & Sneh Milan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: pageText),
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=600&q=80',
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(height: 140, color: context.primary),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Over 4,500 Patidar families gathered at Bhuj for the 62nd Sthapana Diwas Mahotsav. Cultural performances by Yuva Mandal, devotional bhajans by Mahila Mandal, and inspirational addresses by community elders made the celebration unforgettable.',
          style: TextStyle(fontSize: 13, height: 1.6, color: pageText),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: context.primary.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Icon(Icons.volunteer_activism_rounded, color: context.primary, size: 24),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Community Donors contributed ₹42 Lakhs towards the new Higher Education Girls Hostel in Ahmedabad.',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: pageText),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Page 4: Education
  Widget _buildEducationPage(Color pageText, Color pageSubText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'ACADEMIC EXCELLENCE',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: context.primary),
            ),
            Text('PAGE 04', style: TextStyle(fontSize: 11, color: pageSubText)),
          ],
        ),
        const Divider(height: 20),
        Text(
          'Pratibha Samman: 38 Scholars Felicitated',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: pageText),
        ),
        const SizedBox(height: 12),
        Text(
          'Under the guidance of the Education Committee, merit certificates and cash prizes were awarded to students scoring above 90% in board exams. A career guidance workshop was also conducted by global alumni.',
          style: TextStyle(fontSize: 13, height: 1.6, color: pageText),
        ),
        const SizedBox(height: 14),
        _buildScholarRow('Chirag Patel', '99.4% · Gujarat Board Topper', pageText, pageSubText),
        _buildScholarRow('Pooja Vaghani', 'All India Rank 42 · CA Final', pageText, pageSubText),
        _buildScholarRow('Dhaval R. Patel', 'Admitted to IIT Bombay (M.Tech)', pageText, pageSubText),
        _buildScholarRow('Ananya Hirani', 'Gold Medal · M.S. University', pageText, pageSubText),
        const SizedBox(height: 16),
        Text(
          'Applications for next semester education loan assistance open on December 1st via the SKLPS mobile application.',
          style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: pageSubText),
        ),
      ],
    );
  }

  Widget _buildScholarRow(String name, String sub, Color pageText, Color pageSubText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        children: [
          Icon(Icons.workspace_premium, size: 18, color: context.tertiary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: pageText),
                ),
                Text(sub, style: TextStyle(fontSize: 11, color: pageSubText)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Page 5: Global Chapters
  Widget _buildGlobalChaptersPage(Color pageText, Color pageSubText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'WORLDWIDE NETWORK',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: context.primary),
            ),
            Text('PAGE 05', style: TextStyle(fontSize: 11, color: pageSubText)),
          ],
        ),
        const Divider(height: 20),
        Text(
          'Global Chapters: Strengthening Bonds',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: pageText),
        ),
        const SizedBox(height: 12),
        Text(
          'Our chapters across North America, Europe, East Africa, Australia, and the Gulf continues to uphold cultural heritage and support newcomers with housing and employment.',
          style: TextStyle(fontSize: 13, height: 1.6, color: pageText),
        ),
        const SizedBox(height: 14),
        _buildChapterItem('United States (Edison, NJ)', '1,840 active families', 'Navratri Utsav in 3 venues', pageText, pageSubText),
        _buildChapterItem('United Kingdom (London)', '960 families', 'Senior Citizen Day Trip', pageText, pageSubText),
        _buildChapterItem('Kenya (Nairobi & Mombasa)', '880 families', 'Water Well Project Support', pageText, pageSubText),
        _buildChapterItem('UAE (Dubai & Abu Dhabi)', '540 families', 'Business Networking Meet', pageText, pageSubText),
      ],
    );
  }

  Widget _buildChapterItem(String name, String members, String activity, Color pageText, Color pageSubText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: pageText),
                ),
                Text(
                  members,
                  style: TextStyle(fontSize: 11, color: context.primary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(activity, style: TextStyle(fontSize: 11.5, color: pageSubText)),
          ],
        ),
      ),
    );
  }

  // Page 6: Back Cover
  Widget _buildBackCoverPage(Color pageText, Color pageSubText) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.primary, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(Icons.home_work_rounded, size: 40, color: context.primary),
          const SizedBox(height: 10),
          Text(
            'SHREE KUTCH LEVA PATEL SAMAJ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: context.primary),
          ),
          Text('Central Administrative Office', style: TextStyle(fontSize: 11, color: pageSubText)),
          const Divider(height: 28),
          Text(
            'Samaj Bhavan, Near Jubilee Ground,\nBhuj - Kutch 370001, Gujarat, India',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, height: 1.5, color: pageText),
          ),
          const SizedBox(height: 14),
          Text(
            'Phone: +91 2832 250123 / 250456\nEmail: contact@sklps.org\nWebsite: www.sklps.org',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11.5, height: 1.5, color: pageSubText),
          ),
          const Divider(height: 28),
          Text(
            '॥ સર્વે ભવન્તુ સુખિનઃ સર્વે સન્તુ નિરામયાઃ ॥',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.tertiary),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: context.primary,
              foregroundColor: context.onPrimary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
            label: const Text('Download Full High-Res PDF'),
            onPressed: () {
              AppLauncherService.openWebUrl(context, 'https://sklps.org/downloads/${widget.magazine.id}.pdf', title: 'Downloading ${widget.magazine.title}');
            },
          ),
        ],
      ),
    );
  }
}
