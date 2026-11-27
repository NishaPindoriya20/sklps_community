import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import 'news_details_screen.dart';

class NewsListScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const NewsListScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const ['All', 'Education', 'Health & Seva', 'Community', 'Sports', 'Global'];

  static final List<SamajNewsArticle> allArticles = [
    ...SamajNewsArticle.defaultArticles,
    const SamajNewsArticle(
      id: 'news-3',
      category: 'COMMUNITY',
      date: '08 OCT 2024',
      readTime: '3 min read',
      title: 'New Girls Hostel Wing Foundation Stone Laid in Bhuj',
      description: 'A modern 120-bed residential facility for rural girl students pursuing graduation in Bhuj was inaugurated by community elders and donors.',
      imageUrl: 'https://images.unsplash.com/photo-1541829070764-84a7d30dd3f3?auto=format&fit=crop&w=800&q=80',
      author: 'Shri Kantilal Patel',
      authorRole: 'Hostel Trust Committee Trustee',
      quote: 'Empowering our daughters with safe, modern education facilities in urban centers remains the highest priority for our Samaj foundation.',
      quoteAuthor: 'Shri Kantilal Patel',
      keyHighlights: [
        'Total project estimation of ₹4.2 Crores funded via community donor contributions.',
        '120 student rooms, digital library, rooftop solar, and 24x7 security.',
        'Anticipated completion scheduled before the June 2025 academic session.',
      ],
      paragraphs: [
        'The Bhoomi Poojan and foundation stone laying ceremony for the new extension wing of Shree Kutch Leva Patel Girls Hostel was celebrated with traditional rituals near Jubilee Ground, Bhuj.',
        'Over 350 community elders, trustees, and girl students attended the auspicious program. Donors from Kenya, UK, and Surat who contributed generously toward the construction funds were presented with commemorative shawls and mementos.',
        'The executive committee announced that priority room allocations will be reserved for girl students coming from remote talukas of Abdasa, Lakhpat, and Rapar.',
      ],
    ),
    const SamajNewsArticle(
      id: 'news-4',
      category: 'GLOBAL',
      date: '02 OCT 2024',
      readTime: '5 min read',
      title: 'SKLPS Global Business Summit 2024 Announced in London',
      description: 'Over 400 Leva Patel entrepreneurs and investors from India, UK, USA, Kenya, and UAE will convene at Harrow, London this December.',
      imageUrl: 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
      author: 'Haresh Patel',
      authorRole: 'Global Commerce Cell Coordinator',
      quote: 'Our global footprint in manufacturing, logistics, IT, and hospitality provides immense synergy when we collaborate as one unified community.',
      quoteAuthor: 'Haresh Patel',
      keyHighlights: [
        'Two-day international summit on 7-8 December 2024 at SKLPS Complex, Harrow.',
        'B2B exhibition stalls, startup pitch sessions, and bilateral trade talks.',
        'Delegations from Gujarat Chamber and African business councils participating.',
      ],
      paragraphs: [
        'The SKLPS Global Network has formally announced the dates for the Global Business & Innovation Summit 2024 to be hosted by the UK Community Chapter in London.',
        'The convention will focus on next-generation cross-border investments, technology transfer, and providing mentorship to budding entrepreneurs from rural Kutch seeking to export their products globally.',
      ],
    ),
    const SamajNewsArticle(
      id: 'news-5',
      category: 'SPORTS',
      date: '28 SEP 2024',
      readTime: '2 min read',
      title: 'Modern Sports Pavilion & Turf Inaugurated at Bhuj Complex',
      description: 'Featuring FIFA-standard synthetic turf, floodlights for night cricket, and indoor badminton courts for youth training academies.',
      imageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=800&q=80',
      author: 'Jignesh Patel',
      authorRole: 'Yuva Sports Federation Secretary',
      quote: 'Physical fitness and sportsmanship build the resilient character of our future generation.',
      quoteAuthor: 'Jignesh Patel',
      keyHighlights: ['First community sports arena in Kutch with professional LED floodlights.', 'Free weekend coaching sessions for under-16 community children.'],
      paragraphs: [
        'Community youngsters gave a roaring cheer as the new multi-sport astroturf pavilion was inaugurated at the SKLPS Sports Complex, Airport Ring Road, Bhuj.',
        'The arena is equipped to host both cricket and football league matches, with dedicated spectator stands accommodating over 2,000 visitors.',
      ],
    ),
    const SamajNewsArticle(
      id: 'news-6',
      category: 'COMMUNITY',
      date: '22 SEP 2024',
      readTime: '3 min read',
      title: 'Annual Samaj Magazine "Kutch Gurjari" Deepotsavi Issue Released',
      description: 'A collector’s edition featuring inspirational interviews of community pioneers, historical articles, family directories, and youth poetry.',
      imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=800&q=80',
      author: 'Editorial Board',
      authorRole: 'Kutch Gurjari Publications',
      keyHighlights: ['Over 180 pages of curated community literature and socio-cultural reports.', 'Available in both printed glossy edition and free digital PDF in the app.'],
      paragraphs: [
        'The annual Deepotsavi festival issue of "Kutch Gurjari" was unveiled by the editorial trustees at Samaj Bhavan. Digital subscribers can read the issue directly within the app’s Magazines section.',
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SamajNewsArticle> get _filteredArticles {
    return allArticles.where((article) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          article.title.toLowerCase().contains(query) ||
          article.description.toLowerCase().contains(query) ||
          article.author.toLowerCase().contains(query) ||
          article.category.toLowerCase().contains(query);

      final matchesCategory = _selectedCategory == 'All' || article.category.toLowerCase().contains(_selectedCategory.toLowerCase());

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _navigateToDetails(SamajNewsArticle article) {
    Navigator.pushNamed(context, AppRoutes.newsDetails, arguments: article);
  }

  @override
  Widget build(BuildContext context) {
    final articles = _filteredArticles;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. CATEGORY FILTER CHIPS ====================
          //_buildCategoryChips(context),

          // ==================== 3. ARTICLES LIST ====================
          Expanded(
            child: articles.isEmpty
                ? _buildEmptyState(context)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    itemCount: articles.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return _buildNewsCard(context, articles[index]);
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
                        'Latest News',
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
              //       hintText: 'Search news, announcements, reports...',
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

  // ==================== NEWS CARD ====================
  Widget _buildNewsCard(BuildContext context, SamajNewsArticle article) {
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
          onTap: () => _navigateToDetails(article),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    article.imageUrl,
                    width: 95,
                    height: 95,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 95,
                      height: 95,
                      color: context.primary.withValues(alpha: 0.1),
                      child: Center(child: Icon(Icons.newspaper_rounded, color: context.primary, size: 32)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category Tag & Date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(6)),
                            child: Text(
                              article.category,
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.primary, letterSpacing: 0.5),
                            ),
                          ),
                          Text(article.readTime, style: TextStyle(fontSize: 11, color: context.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Title
                      Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.25),
                      ),
                      const SizedBox(height: 6),

                      // Date & Author
                      Row(
                        children: [
                          Icon(Icons.calendar_today_outlined, size: 12, color: context.textSecondary),
                          const SizedBox(width: 4),
                          Text(article.date, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                          const SizedBox(width: 8),
                          Text('•', style: TextStyle(color: context.textSecondary)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              article.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 11.5, color: context.textSecondary),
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
              child: Icon(Icons.article_outlined, size: 44, color: context.accentYellow),
            ),
            const SizedBox(height: 16),
            Text(
              'No news found',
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
