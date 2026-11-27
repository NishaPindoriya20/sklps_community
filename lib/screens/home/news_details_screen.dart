import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/app_launcher_service.dart';

class SamajNewsArticle {
  final String id;
  final String category;
  final String date;
  final String readTime;
  final String title;
  final String description;
  final String imageUrl;
  final String author;
  final String authorRole;
  final List<String> paragraphs;
  final List<String> keyHighlights;
  final String? quote;
  final String? quoteAuthor;

  const SamajNewsArticle({
    required this.id,
    required this.category,
    required this.date,
    required this.readTime,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.author,
    required this.authorRole,
    required this.paragraphs,
    required this.keyHighlights,
    this.quote,
    this.quoteAuthor,
  });

  // Pre-configured curated articles for the SKLPS Community
  static final List<SamajNewsArticle> defaultArticles = [
    const SamajNewsArticle(
      id: 'news-1',
      category: 'EDUCATION',
      date: '15 OCT 2024',
      readTime: '4 min read',
      title: '38 students felicitated at Samaj Pratibha Samman 2024',
      description: 'Toppers from Class 10, 12 and higher education were honoured with trophies, certificates and merit scholarships at Samaj Bhavan Bhuj.',
      imageUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=800&q=80',
      author: 'Prof. Bharat Patel',
      authorRole: 'Education Committee Convenor',
      quote: 'Our children represent the bright future of our Samaj. Financial constraints must never hinder a meritorious student from reaching their potential.',
      quoteAuthor: 'Shri Rameshbhai Patel, President',
      keyHighlights: [
        'Total scholarship corpus of ₹18.5 Lakhs distributed to 38 meritorious students.',
        '14 students entering premier engineering & medical institutions recognized.',
        'Announcement of overseas student mentorship program by USA & UK chapters.',
        'Special felicitation for 3 civil services exam qualifiers from our community.',
      ],
      paragraphs: [
        'The Shree Kutch Leva Patel Samaj Education Committee organized the grand annual Pratibha Samman Samaroh at the central auditorium in Bhuj on Sunday morning. Over 600 community elders, parents, and youth attended the ceremony.',
        'This year witnessed historic achievements, with 38 outstanding students being awarded merit citations. The Karobari Samiti announced that every student receiving top honours will be paired with an industry mentor from the SKLPS Global Network to guide their career and internship choices.',
        'During the keynote address, committee office bearers highlighted that the education assistance fund has now expanded to support competitive exam coaching for UPSC, GPSC, and GATE aspirants. Registration for the upcoming academic cycle will open in December through the official SKLPS mobile application.',
      ],
    ),
    const SamajNewsArticle(
      id: 'news-2',
      category: 'HEALTH & SEVA',
      date: '12 OCT 2024',
      readTime: '3 min read',
      title: 'Free Mega Medical Check-up Camp Serves 500+ Families',
      description: 'Organized by the Seva & Arogya Committee with 22 volunteer doctors providing free diagnostic consultations, eye screenings, and medicines.',
      imageUrl: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=800&q=80',
      author: 'Dr. Pravin Joshi',
      authorRole: 'Health Committee Convenor',
      quote: 'Preventative healthcare is our priority. Catching lifestyle conditions early protects the livelihood of our hardworking community members.',
      quoteAuthor: 'Dr. Ashok Bhatt, Head of Medical Wing',
      keyHighlights: [
        'Free blood work, ECG, and diabetes screening for over 520 registered members.',
        'Free cataract surgeries scheduled for 35 senior citizens at partner hospital.',
        'Distribution of subsidized eyeglasses and 3-month essential diabetes medicines.',
        'Blood donation drive collected 114 units for the Bhuj Civil Blood Bank.',
      ],
      paragraphs: [
        'The sprawling premises of Samaj Vadi hosted a high-capacity multi-specialty medical camp over the weekend. A dedicated team of 22 volunteer doctors spanning cardiology, ophthalmology, orthopedics, and pediatric care offered consultations completely free of charge.',
        'Seniors and farming families from 18 surrounding villages arrived in transport arranged by local youth volunteers. In addition to primary screenings, 35 seniors were diagnosed with advanced cataracts and have been scheduled for surgical care sponsored by the Samaj Seva Trust.',
        'The medical cell also inaugurated a digital health registry on the SKLPS platform where members can request emergency blood assistance and medical loan equipment such as oxygen concentrators and wheelchairs.',
      ],
    ),
    const SamajNewsArticle(
      id: 'news-3',
      category: 'GLOBAL CHAPTERS',
      date: '09 OCT 2024',
      readTime: '5 min read',
      title: 'USA Chapter Announces New Executive Committee for 2024–2026',
      description: 'The Edison, New Jersey chapter welcomes 11 new executive members representing East Coast, Midwest, and West Coast zones.',
      imageUrl: 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=800&q=80',
      author: 'Dr. Mukesh Patel',
      authorRole: 'President, USA Chapter',
      quote: 'Even thousands of miles away from our homeland, the spirit of unity and cultural roots keeps the global Patidar fraternity bonded as one family.',
      quoteAuthor: 'Dr. Mukesh Patel',
      keyHighlights: [
        'Unanimous election of office bearers representing New Jersey, Chicago, and Houston.',
        'New initiative launched to assist students arriving from India with housing & tuition support.',
        'Samaj Sandesh Global Edition to feature business success stories of Patidar entrepreneurs in North America.',
        'Planning underway for the 2025 North American SKLPS Convention.',
      ],
      paragraphs: [
        'The United States Chapter of Shree Kutch Leva Patel Samaj held its biennial general assembly in Edison, New Jersey. Community leaders from over twelve American states gathered in person and via virtual link to elect the governing body for the 2024–2026 tenure.',
        'The newly inducted committee pledged to strengthen youth engagement through regional sports tournaments, cultural festivals, and an alumni networking forum. A special welfare desk has also been instituted to support new immigrants, international students, and visiting parents from India.',
        'President Dr. Mukesh Patel expressed deep gratitude to the central committee in Bhuj for their continual guidance and noted that the US Chapter will actively contribute to upcoming welfare and hostel infrastructure projects in Gujarat.',
      ],
    ),
  ];
}

class NewsDetailsScreen extends StatefulWidget {
  final SamajNewsArticle article;

  const NewsDetailsScreen({super.key, required this.article});

  @override
  State<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}

class _NewsDetailsScreenState extends State<NewsDetailsScreen> {
  bool _isBookmarked = false;

  void _shareArticle() {
    AppLauncherService.openWebUrl(context, 'https://sklps.org/news/${widget.article.id}', title: 'Share: ${widget.article.title}');
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(_isBookmarked ? 'Article saved to bookmarks' : 'Article removed from bookmarks'), duration: const Duration(seconds: 2), behavior: SnackBarBehavior.floating));
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      backgroundColor: context.bg,
      body: CustomScrollView(
        slivers: [
          // Hero Sliver App Bar
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: context.primary,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: context.card.withValues(alpha: 0.85), shape: BoxShape.circle),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: context.textPrimary, size: 20),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(color: context.card.withValues(alpha: 0.85), shape: BoxShape.circle),
                child: IconButton(
                  icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border_rounded, color: _isBookmarked ? context.primary : context.textPrimary, size: 20),
                  onPressed: _toggleBookmark,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 8, right: 14, left: 4),
                decoration: BoxDecoration(color: context.card.withValues(alpha: 0.85), shape: BoxShape.circle),
                child: IconButton(
                  icon: Icon(Icons.share_outlined, color: context.textPrimary, size: 20),
                  onPressed: _shareArticle,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(color: context.primary),
                  ),
                  // Dark gradient overlay for readability
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withValues(alpha: 0.45), Colors.transparent, Colors.black.withValues(alpha: 0.75)],
                      ),
                    ),
                  ),
                  // Bottom category and read time tags on image
                  Positioned(
                    left: 18,
                    bottom: 16,
                    right: 18,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: context.primary, borderRadius: BorderRadius.circular(8)),
                          child: Text(
                            article.category,
                            style: TextStyle(color: context.onPrimary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: [
                              Icon(Icons.access_time_rounded, size: 12, color: context.onPrimary),
                              const SizedBox(width: 4),
                              Text(
                                article.readTime,
                                style: TextStyle(color: context.onPrimary, fontSize: 11, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Article Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date row
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 13, color: context.textSecondary),
                      const SizedBox(width: 6),
                      Text(
                        article.date,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.textSecondary),
                      ),
                      const Spacer(),
                      Text(
                        'SKLPS BULLETIN',
                        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 1.0, color: context.tertiary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Headline
                  Text(
                    article.title,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'serif', color: context.textPrimary, height: 1.3),
                  ),
                  const SizedBox(height: 16),

                  // Author Byline Card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: context.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: context.border),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: context.primary.withValues(alpha: 0.15),
                          child: Icon(Icons.person, color: context.primary, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                article.author,
                                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                              ),
                              const SizedBox(height: 2),
                              Text(article.authorRole, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: context.tertiary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(6)),
                          child: Text(
                            'Official',
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.tertiary),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Lede / Subtitle
                  Text(
                    article.description,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, color: context.textPrimary.withValues(alpha: 0.85), height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  // Key Highlights Box
                  if (article.keyHighlights.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.primary.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: context.primary.withValues(alpha: 0.2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.stars_rounded, color: context.primary, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                'Key Highlights',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.primary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ...article.keyHighlights.map(
                            (hl) => Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: Icon(Icons.check_circle_outline, size: 14, color: context.primary),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(hl, style: TextStyle(fontSize: 13, height: 1.4, color: context.textPrimary)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                  ],

                  // Article Paragraphs
                  ...article.paragraphs.map(
                    (p) => Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Text(p, style: TextStyle(fontSize: 14.5, height: 1.65, color: context.textPrimary)),
                    ),
                  ),

                  // Quote Callout
                  if (article.quote != null) ...[
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 12),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: context.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border(left: BorderSide(color: context.primary, width: 4)),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.format_quote_rounded, size: 28, color: context.primary),
                          const SizedBox(height: 6),
                          Text(
                            article.quote!,
                            style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic, height: 1.5, color: context.textPrimary),
                          ),
                          if (article.quoteAuthor != null) ...[
                            const SizedBox(height: 10),
                            Text(
                              '— ${article.quoteAuthor!}',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.tertiary),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  const Divider(height: 40),

                  // Related Stories Section
                  Text(
                    'More from SKLPS News',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif', color: context.textPrimary),
                  ),
                  const SizedBox(height: 14),

                  ...SamajNewsArticle.defaultArticles.where((a) => a.id != article.id).map((related) => _buildRelatedCard(context, related)),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedCard(BuildContext context, SamajNewsArticle related) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushReplacementNamed(AppRoutes.newsDetails, arguments: related);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 72,
                height: 72,
                child: Image.network(
                  related.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(color: context.primary),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    related.category,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.tertiary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    related.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.25),
                  ),
                  const SizedBox(height: 4),
                  Text(related.date, style: TextStyle(fontSize: 11, color: context.textSecondary)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 14, color: context.textSecondary),
          ],
        ),
      ),
    );
  }
}
