import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class SamajPhotoAlbum {
  final String id;
  final String title;
  final String category;
  final int photosCount;
  final String coverUrl;
  final String date;
  final List<String> samplePhotos;

  const SamajPhotoAlbum({required this.id, required this.title, required this.category, required this.photosCount, required this.coverUrl, required this.date, required this.samplePhotos});

  static const List<SamajPhotoAlbum> defaultAlbums = [
    SamajPhotoAlbum(
      id: 'album-1',
      title: 'Samuh Lagna 2024',
      category: 'Samuh Lagna',
      photosCount: 86,
      coverUrl: 'https://images.unsplash.com/photo-1583939003579-730e3918a45a?auto=format&fit=crop&w=600&q=80',
      date: 'Feb 2024',
      samplePhotos: [
        'https://images.unsplash.com/photo-1583939003579-730e3918a45a?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1519741497674-611481863552?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1511285560929-80b456fea0bc?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1520854221256-17451cc331bf?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1529636798458-92182e662485?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-2',
      title: 'Ganesh Utsav Celebrations',
      category: 'Festivals',
      photosCount: 42,
      coverUrl: 'https://images.unsplash.com/photo-1567157577867-05ccb1388e66?auto=format&fit=crop&w=600&q=80',
      date: 'Sep 2024',
      samplePhotos: [
        'https://images.unsplash.com/photo-1567157577867-05ccb1388e66?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1609137144822-4217316715b7?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-3',
      title: 'Sharad Utsav & Garba Raas',
      category: 'Cultural',
      photosCount: 128,
      coverUrl: 'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=600&q=80',
      date: 'Oct 2024',
      samplePhotos: [
        'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-4',
      title: 'Samaj Cricket League Season 4',
      category: 'Sports',
      photosCount: 64,
      coverUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=600&q=80',
      date: 'Nov 2023',
      samplePhotos: [
        'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1531415074868-036b1c5f53ec?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1519766304817-4f37bda74a29?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-5',
      title: 'Diwali Sneh Milan Mahotsav',
      category: 'Festivals',
      photosCount: 95,
      coverUrl: 'https://images.unsplash.com/photo-1576487248805-cf45f6bcc67f?auto=format&fit=crop&w=600&q=80',
      date: 'Nov 2023',
      samplePhotos: [
        'https://images.unsplash.com/photo-1576487248805-cf45f6bcc67f?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-6',
      title: 'Pratibha Samman Samaroh',
      category: 'Community',
      photosCount: 54,
      coverUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=600&q=80',
      date: 'Aug 2024',
      samplePhotos: [
        'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1577495508048-b635879837f1?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-7',
      title: '60th Sthapana Diwas Mahotsav',
      category: 'Community',
      photosCount: 110,
      coverUrl: 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=600&q=80',
      date: 'Dec 2023',
      samplePhotos: [
        'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?auto=format&fit=crop&w=800&q=80',
      ],
    ),
    SamajPhotoAlbum(
      id: 'album-8',
      title: 'Free Medical Camp & Blood Drive',
      category: 'Community',
      photosCount: 38,
      coverUrl: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=600&q=80',
      date: 'Oct 2024',
      samplePhotos: [
        'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=800&q=80',
        'https://images.unsplash.com/photo-1584515979956-d9f6e5d09982?auto=format&fit=crop&w=800&q=80',
      ],
    ),
  ];
}

class PhotoGalleryListScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const PhotoGalleryListScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<PhotoGalleryListScreen> createState() => _PhotoGalleryListScreenState();
}

class _PhotoGalleryListScreenState extends State<PhotoGalleryListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const ['All', 'Festivals', 'Cultural', 'Samuh Lagna', 'Sports', 'Community'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SamajPhotoAlbum> get _filteredAlbums {
    return SamajPhotoAlbum.defaultAlbums.where((album) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch = query.isEmpty || album.title.toLowerCase().contains(query) || album.category.toLowerCase().contains(query);

      final matchesCategory = _selectedCategory == 'All' || album.category.toLowerCase() == _selectedCategory.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _openAlbumViewer(SamajPhotoAlbum album) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => AlbumPageViewScreen(album: album)));
  }

  @override
  Widget build(BuildContext context) {
    final albums = _filteredAlbums;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. CATEGORY FILTER CHIPS ====================
          //_buildCategoryChips(context),

          // ==================== 3. ALBUMS GRID ====================
          Expanded(
            child: albums.isEmpty
                ? _buildEmptyState(context)
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14, childAspectRatio: 0.82),
                    itemCount: albums.length,
                    itemBuilder: (context, index) {
                      return _buildAlbumCard(context, albums[index]);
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
                        'Photo Gallery',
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
              // const SizedBox(height: 14),

              // // Search Bar
              // Container(
              //   decoration: BoxDecoration(
              //     color: context.card,
              //     borderRadius: BorderRadius.circular(14),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.black.withValues(alpha: 0.08),
              //         blurRadius: 8,
              //         offset: const Offset(0, 2),
              //       ),
              //     ],
              //   ),
              //   child: TextField(
              //     controller: _searchController,
              //     onChanged: (val) => setState(() => _searchQuery = val),
              //     style: TextStyle(
              //       fontSize: 14.5,
              //       color: context.textPrimary,
              //       fontWeight: FontWeight.w500,
              //     ),
              //     decoration: InputDecoration(
              //       hintText: 'Search photo albums...',
              //       hintStyle: TextStyle(fontSize: 14, color: context.textHint),
              //       prefixIcon: Icon(Icons.search_rounded, color: context.textSecondary, size: 22),
              //       suffixIcon: _searchQuery.isNotEmpty
              //           ? IconButton(
              //               icon: const Icon(Icons.clear, size: 18),
              //               color: context.textSecondary,
              //               onPressed: () {
              //                 _searchController.clear();
              //                 setState(() => _searchQuery = '');
              //               },
              //             )
              //           : null,
              //       border: InputBorder.none,
              //       contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== CATEGORY FILTER CHIPS ====================
  Widget _buildCategoryChips(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 14, bottom: 4),
      height: 38,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = _selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? context.primary : context.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? context.primary : context.border),
              ),
              child: Center(
                child: Text(
                  cat,
                  style: TextStyle(fontSize: 12.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w600, color: isSelected ? context.onPrimary : context.textSecondary),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==================== ALBUM CARD ====================
  Widget _buildAlbumCard(BuildContext context, SamajPhotoAlbum album) {
    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openAlbumViewer(album),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover Image with Badge
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(
                        album.coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: context.primary.withValues(alpha: 0.1),
                          child: Center(child: Icon(Icons.photo_library_rounded, color: context.primary, size: 36)),
                        ),
                      ),
                    ),

                    // Photo Count Badge (Bottom Right)
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.7), borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.photo_library_outlined, size: 12, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(
                              '${album.photosCount}',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Title and details
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      album.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Text(
                        //   album.category,
                        //   style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.primary),
                        // ),
                        Text(album.date, style: TextStyle(fontSize: 10.5, color: context.textSecondary)),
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
              child: Icon(Icons.photo_album_outlined, size: 44, color: context.accentYellow),
            ),
            const SizedBox(height: 16),
            Text(
              'No albums found',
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

// ==================== ALBUM PAGEVIEW SCREEN ====================
class AlbumPageViewScreen extends StatefulWidget {
  final SamajPhotoAlbum album;
  final int initialIndex;

  const AlbumPageViewScreen({super.key, required this.album, this.initialIndex = 0});

  @override
  State<AlbumPageViewScreen> createState() => _AlbumPageViewScreenState();
}

class _AlbumPageViewScreenState extends State<AlbumPageViewScreen> {
  late PageController _pageController;
  late int _currentIndex;
  bool _showOverlays = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onThumbnailTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  void _toggleOverlays() {
    setState(() {
      _showOverlays = !_showOverlays;
    });
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 280), curve: Curves.easeInOut);
    }
  }

  void _nextPage() {
    if (_currentIndex < widget.album.samplePhotos.length - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    final photos = widget.album.samplePhotos;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // ==================== 1. PAGEVIEW (SWIPEABLE PHOTOS) ====================
          GestureDetector(
            onTap: _toggleOverlays,
            child: PageView.builder(
              controller: _pageController,
              itemCount: photos.length,
              onPageChanged: (idx) {
                setState(() {
                  _currentIndex = idx;
                });
              },
              itemBuilder: (context, index) {
                final photoUrl = photos[index];
                return Center(
                  child: InteractiveViewer(
                    panEnabled: true,
                    minScale: 0.8,
                    maxScale: 3.5,
                    child: Image.network(
                      photoUrl,
                      fit: BoxFit.contain,
                      loadingBuilder: (ctx, child, progress) {
                        if (progress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            color: context.tertiary,
                            value: progress.expectedTotalBytes != null ? progress.cumulativeBytesLoaded / (progress.expectedTotalBytes ?? 1) : null,
                          ),
                        );
                      },
                      errorBuilder: (_, _, _) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.broken_image_rounded, color: context.textHint, size: 54),
                            const SizedBox(height: 12),
                            Text('Unable to load image', style: TextStyle(color: context.onPrimary, fontSize: 13)),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ==================== 2. PREVIOUS & NEXT CHEVRONS ====================
          if (_showOverlays && photos.length > 1) ...[
            if (_currentIndex > 0)
              Positioned(
                left: 12,
                top: 0,
                bottom: 120,
                child: Center(
                  child: GestureDetector(
                    onTap: _previousPage,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 26),
                    ),
                  ),
                ),
              ),
            if (_currentIndex < photos.length - 1)
              Positioned(
                right: 12,
                top: 0,
                bottom: 120,
                child: Center(
                  child: GestureDetector(
                    onTap: _nextPage,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: const Icon(Icons.chevron_right_rounded, color: Colors.white, size: 26),
                    ),
                  ),
                ),
              ),
          ],

          // ==================== 3. TOP APP BAR OVERLAY ====================
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            top: _showOverlays ? 0 : -120,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withValues(alpha: 0.85), Colors.black.withValues(alpha: 0.0)]),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  children: [
                    // Back button
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle),
                        child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Title & Subtitle
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.album.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 2),
                          Text('${widget.album.category} · ${widget.album.date}', style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 11.5)),
                        ],
                      ),
                    ),

                    // Photo Counter Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        '${_currentIndex + 1} / ${photos.length}',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 6),

                    // Share button
                    // IconButton(
                    //   icon: const Icon(Icons.share_outlined,
                    //       color: Colors.white, size: 20),
                    //   onPressed: () {
                    //     ScaffoldMessenger.of(context).showSnackBar(
                    //       SnackBar(
                    //         content: Text(
                    //             'Sharing photo from ${widget.album.title}...'),
                    //         backgroundColor: context.primary,
                    //         behavior: SnackBarBehavior.floating,
                    //         shape: RoundedRectangleBorder(
                    //             borderRadius: BorderRadius.circular(10)),
                    //       ),
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
            ),
          ),

          // ==================== 4. BOTTOM THUMBNAIL CAROUSEL OVERLAY ====================
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            bottom: _showOverlays ? 0 : -140,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withValues(alpha: 0.9), Colors.black.withValues(alpha: 0.0)]),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Caption / Info
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Swipe or tap to view photos', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 11.5)),
                          Text(
                            '${widget.album.photosCount} photos in album',
                            style: TextStyle(color: context.tertiary, fontSize: 11.5, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),

                    // Thumbnail Strip
                    SizedBox(
                      height: 58,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: photos.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, idx) {
                          final isCurrent = _currentIndex == idx;
                          return GestureDetector(
                            onTap: () => _onThumbnailTapped(idx),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: isCurrent ? context.tertiary : Colors.white.withValues(alpha: 0.3), width: isCurrent ? 2.5 : 1),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(7),
                                child: Image.network(
                                  photos[idx],
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Container(
                                    color: Colors.white12,
                                    child: const Icon(Icons.broken_image, size: 16, color: Colors.white38),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
