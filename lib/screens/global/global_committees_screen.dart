import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'global_chapter_details_screen.dart';
import 'global_chapter_model.dart';

class GlobalCommitteesScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const GlobalCommitteesScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<GlobalCommitteesScreen> createState() => _GlobalCommitteesScreenState();
}

class _GlobalCommitteesScreenState extends State<GlobalCommitteesScreen> {
  String _selectedRegion = 'All';
  String _selectedChapterId = 'us';

  final List<String> _regions = const ['All', 'Americas', 'Europe', 'Middle East', 'Asia Pacific', 'Africa'];

  List<GlobalChapter> get _filteredChapters {
    return GlobalData.chapters.where((chapter) {
      final matchesRegion = _selectedRegion == 'All' || chapter.region == _selectedRegion;
      return matchesRegion;
    }).toList();
  }

  Color _getBadgeColor(BuildContext context, String code) {
    switch (code) {
      case 'US':
      case 'AU':
        return context.secondary;
      case 'GB':
      case 'CA':
        return context.primary;
      case 'AE':
      case 'KE':
        return context.success;
      default:
        return context.tertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final chapters = _filteredChapters;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER WITH SEARCH ====================
          _buildHeader(context),

          // ==================== 2. REGION FILTER CHIPS ====================
          _buildRegionChips(context),

          // ==================== 3. 2-COLUMN CHAPTERS GRID ====================
          Expanded(
            child: chapters.isEmpty
                ? _buildEmptyState(context)
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.3),
                    itemCount: chapters.length,
                    itemBuilder: (context, index) {
                      final chapter = chapters[index];
                      final isSelected = _selectedChapterId == chapter.id;

                      return _buildChapterCard(context, chapter, isSelected);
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
                    // Centered Screen Title
                    Center(
                      child: Text(
                        'Global Committees',
                        style: TextStyle(
                          fontSize: 22,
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
                              color: Colors.white.withValues(alpha: 0.16),
                              shape: BoxShape.circle,
                            ),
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

  // ==================== REGIONAL FILTER CHIPS ====================
  Widget _buildRegionChips(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _regions.length,
        itemBuilder: (context, index) {
          final region = _regions[index];
          final isSelected = _selectedRegion == region;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRegion = region;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? context.primary : context.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? context.primary : context.border),
                  boxShadow: isSelected ? [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 6, offset: const Offset(0, 2))] : null,
                ),
                child: Center(
                  child: Text(
                    region,
                    style: TextStyle(fontSize: 13, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.onPrimary : context.textPrimary),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== CHAPTER GRID CARD ====================
  Widget _buildChapterCard(BuildContext context, GlobalChapter chapter, bool isSelected) {
    final badgeColor = _getBadgeColor(context, chapter.countryCode);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedChapterId = chapter.id;
        });
        Navigator.push(context, MaterialPageRoute(builder: (_) => GlobalChapterDetailsScreen(chapter: chapter)));
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? context.primary : context.border, width: isSelected ? 1.8 : 1),
          boxShadow: [BoxShadow(color: isSelected ? Colors.black.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.03), blurRadius: isSelected ? 8 : 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top Row: Flag Code Badge + Check / Arrow
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Flag Code Badge
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: badgeColor, borderRadius: BorderRadius.circular(12)),
                  child: Center(
                    child: Text(
                      chapter.countryCode,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.onPrimary),
                    ),
                  ),
                ),

                // Trailing: Check or Arrow
                if (isSelected)
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(color: context.primary, shape: BoxShape.circle),
                    child: Icon(Icons.check, size: 14, color: context.onPrimary),
                  )
                else
                  Icon(Icons.chevron_right, size: 20, color: context.textSecondary),
              ],
            ),

            // Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Country Name
                Text(
                  chapter.countryName,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),

                // Cities Summary
                Text(
                  chapter.citiesSummary,
                  style: TextStyle(fontSize: 11.5, color: context.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Members count with gold icon
                Row(
                  children: [
                    Icon(Icons.group, size: 13, color: context.tertiary),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '${_formatNumber(chapter.members)} members',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: context.tertiary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 48, color: context.textSecondary),
          const SizedBox(height: 12),
          Text(
            'No chapters found',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 4),
          Text('Try selecting another region', style: TextStyle(fontSize: 13, color: context.textSecondary)),
        ],
      ),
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
