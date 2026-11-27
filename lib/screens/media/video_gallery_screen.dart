import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class VideoItem {
  final String id;
  final String title;
  final String category;
  final String duration;
  final String date;
  final String description;
  final bool isFeatured;

  const VideoItem({required this.id, required this.title, required this.category, required this.duration, required this.date, required this.description, this.isFeatured = false});
}

class VideoGalleryScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const VideoGalleryScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<VideoGalleryScreen> createState() => _VideoGalleryScreenState();
}

class _VideoGalleryScreenState extends State<VideoGalleryScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = const ['All', 'Events', 'Celebrations', 'Meetings'];

  static const VideoItem _featuredVideo = VideoItem(
    id: 'feat_1',
    title: 'Annual Samaj Mahotsav 2025',
    category: 'Events',
    duration: '12:40',
    date: 'Dec 2025',
    description: 'Highlights of cultural performances, felicitations and community dinner.',
    isFeatured: true,
  );

  static const List<VideoItem> _videoList = [
    VideoItem(
      id: 'vid_1',
      title: 'Navratri Garba Night',
      category: 'Celebrations',
      duration: '08:15',
      date: 'Oct 2025',
      description: 'Mega Sharad Utsav Raas-Garba celebrations with over 3,000 community members in Surat.',
    ),
    VideoItem(
      id: 'vid_2',
      title: 'General Body Meeting',
      category: 'Meetings',
      duration: '22:30',
      date: 'Aug 2025',
      description: 'Annual general assembly reviewing committee reports, education trusts, and upcoming Bhavan expansions.',
    ),
    VideoItem(
      id: 'vid_3',
      title: 'Mass Marriage Ceremony',
      category: 'Events',
      duration: '15:45',
      date: 'May 2025',
      description: '32nd Samuh Lagna Mahotsav blessing 28 couples with community elders and dignitaries.',
    ),
    VideoItem(
      id: 'vid_4',
      title: 'Youth Sports League Finals',
      category: 'Events',
      duration: '10:20',
      date: 'Jan 2025',
      description: 'Thrilling finals of cricket and volleyball tournament organized by Yuva Mandal in Ahmedabad.',
    ),
    VideoItem(
      id: 'vid_5',
      title: 'Career Guidance Seminar',
      category: 'Meetings',
      duration: '35:10',
      date: 'Nov 2024',
      description: 'Interactive career guidance seminar with senior doctors, engineers, and chartered accountants.',
    ),
    VideoItem(
      id: 'vid_6',
      title: 'Senior Citizens Felicitation',
      category: 'Celebrations',
      duration: '18:40',
      date: 'Sep 2024',
      description: 'Heartwarming felicitation of 50+ senior community members for dedicated Samaj leadership.',
    ),
  ];

  List<VideoItem> get _filteredVideos {
    if (_selectedCategory == 'All') {
      return _videoList;
    }
    return _videoList.where((v) => v.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
  }

  void _playVideo(VideoItem video) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (bottomSheetContext, setModalState) {
            bool isPlaying = true;
            double progress = 0.35;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Video Player Simulation
                  Container(
                    height: 205,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: LinearGradient(colors: [context.primaryDark, context.primary, context.tertiary], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Center Play / Pause Button
                        GestureDetector(
                          onTap: () {
                            setModalState(() {
                              isPlaying = !isPlaying;
                            });
                          },
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.92), shape: BoxShape.circle),
                            child: Icon(isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 38, color: context.primary),
                          ),
                        ),

                        // HD Badge Top Left
                        Positioned(
                          top: 12,
                          left: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              'HD 1080p',
                              style: TextStyle(color: context.onPrimary, fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),

                        // Duration Badge Bottom Right
                        Positioned(
                          bottom: 12,
                          right: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              video.duration,
                              style: TextStyle(color: context.onPrimary, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Progress Scrubber Bar
                  Row(
                    children: [
                      Text(
                        '03:45',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.textSecondary),
                      ),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                            overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                            trackHeight: 3,
                            activeTrackColor: context.primary,
                            inactiveTrackColor: context.border,
                            thumbColor: context.primary,
                          ),
                          child: Slider(
                            value: progress,
                            onChanged: (val) {
                              setModalState(() {
                                progress = val;
                              });
                            },
                          ),
                        ),
                      ),
                      Text(
                        video.duration,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.textSecondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Title
                  Text(
                    video.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
                  ),
                  const SizedBox(height: 6),

                  // Sub info
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(6)),
                        child: Text(
                          video.category,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.primary),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('•  ${video.duration}  •  ${video.date}', style: TextStyle(fontSize: 13, color: context.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Description
                  Text(video.description, style: TextStyle(fontSize: 13.5, height: 1.45, color: context.textSecondary)),
                  const SizedBox(height: 20),

                  // Watch & Share buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Playing ${video.title} in HD stream...'),
                                backgroundColor: context.primary,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                          icon: Icon(Icons.play_circle_fill_rounded, color: context.onPrimary, size: 20),
                          label: Text(
                            'Watch in Fullscreen',
                            style: TextStyle(color: context.onPrimary, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.primary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            minimumSize: const Size.fromHeight(46),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Video link for "${video.title}" copied!'),
                              backgroundColor: context.primaryDark,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          );
                        },
                        icon: Icon(Icons.share_outlined, color: context.textPrimary),
                        style: IconButton.styleFrom(
                          backgroundColor: context.bg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),

                            side: BorderSide(color: context.border),
                          ),
                          minimumSize: const Size(46, 46),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = _filteredVideos;

    return Scaffold(
      backgroundColor: context.bg,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================== 1. CURVED MAROON HEADER ====================
            _buildHeader(context),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ==================== 2. FEATURED VIDEO ====================
                  _buildFeaturedVideo(context, _featuredVideo),
                  const SizedBox(height: 20),

                  // ==================== 3. CATEGORY FILTER CHIPS ====================
                  _buildCategoryChips(context),
                  const SizedBox(height: 16),

                  // ==================== 4. VIDEO LIST ====================
                  ...filteredList.map((video) => Padding(padding: const EdgeInsets.only(bottom: 14), child: _buildVideoCard(context, video))),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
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
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
          child: Row(
            children: [
              if (widget.showBackButton)
                GestureDetector(
                  onTap: widget.onBack ?? () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.16), shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back, color: context.onPrimary, size: 20),
                  ),
                )
              else
                const SizedBox(width: 40),
              const SizedBox(width: 14),
              Text(
                'Video Gallery',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== FEATURED VIDEO ====================
  // Directly mirrors the design screenshot:
  // Standalone rounded 16:9 thumbnail + title and subtitle right on page background
  Widget _buildFeaturedVideo(BuildContext context, VideoItem video) {
    return GestureDetector(
      onTap: () => _playVideo(video),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Thumbnail Container
          Container(
            height: 205,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(colors: [context.primary, context.primaryLight, context.accentYellow], begin: Alignment.topLeft, end: Alignment.bottomRight),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Center White Play Button
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: context.onPrimary.withValues(alpha: 0.95),
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.16), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Icon(Icons.play_arrow_rounded, size: 34, color: context.primary),
                ),

                // Duration Badge at bottom-right
                Positioned(
                  bottom: 12,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.72), borderRadius: BorderRadius.circular(6)),
                    child: Text(
                      video.duration,
                      style: TextStyle(color: context.onPrimary, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Title & Description (Directly on scaffold background)
          Text(
            video.title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(video.description, style: TextStyle(fontSize: 13.5, color: context.textSecondary, height: 1.4)),
        ],
      ),
    );
  }

  // ==================== CATEGORY FILTER CHIPS ====================
  Widget _buildCategoryChips(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((category) {
          final isSelected = _selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? context.primary : context.card,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: isSelected ? context.primary : context.border, width: 1),
                ),
                child: Text(
                  category,
                  style: TextStyle(fontSize: 13, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.onPrimary : context.textPrimary),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ==================== VIDEO ITEM CARD ====================
  Widget _buildVideoCard(BuildContext context, VideoItem video) {
    // Distinct rich gradients for video categories matching design
    final List<Color> thumbGradient = video.category == 'Celebrations'
        ? [context.accentYellow, context.tertiary]
        : video.category == 'Meetings'
        ? [context.primary, context.primaryDark]
        : [context.tertiary, context.primaryLight];

    return GestureDetector(
      onTap: () => _playVideo(video),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.border, width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            // Left: Thumbnail with gradient and centered play icon
            Container(
              width: 104,
              height: 74,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(colors: thumbGradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: Center(
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.92), shape: BoxShape.circle),
                  child: Icon(Icons.play_arrow_rounded, size: 20, color: context.primary),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // Right: Video Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text('${video.category} · ${video.duration}', style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                  const SizedBox(height: 2),
                  Text(video.date, style: TextStyle(fontSize: 12, color: context.textHint)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
