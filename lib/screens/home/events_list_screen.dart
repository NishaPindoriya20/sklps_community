import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import 'event_details_screen.dart';

class EventsListScreen extends StatefulWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const EventsListScreen({super.key, this.showBackButton = true, this.onBack});

  @override
  State<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends State<EventsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = const ['All', 'Cultural', 'Meetings', 'Sports', 'Seva & Health', 'Youth'];

  static const List<SamajEventItem> allEvents = [
    SamajEventItem(
      id: 'event-garba',
      title: 'Sharad Utsav Garba Night 2024',
      month: 'OCT',
      day: '19',
      time: '7:30 PM – 11:30 PM',
      date: 'Saturday, 19 October 2024',
      location: 'Samaj Vadi, Navrangpura',
      venueAddress: 'Near Gujarat College, Ellisbridge, Ahmedabad, Gujarat 380006',
      organizer: 'Yuva Mandal & Mahila Mandal Committee',
      contactPhone: '+91 98250 88990',
      imageUrl: 'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=800&q=80',
      description: 'Join us for the most awaited cultural evening of the year! Traditional Dandiya-Raas, live Gujarati orchestra, prizes for best attire, and authentic Kathiyawadi dinner coupons.',
      schedule: [
        {'time': '07:30 PM', 'title': 'Arrival & Aarti of Maa Umiya'},
        {'time': '08:00 PM', 'title': 'Traditional Raas & Dandiya begins'},
        {'time': '09:45 PM', 'title': 'Youth Choreography & Special Performance'},
        {'time': '10:30 PM', 'title': 'Community Dinner & Prize Distribution'},
      ],
    ),
    SamajEventItem(
      id: 'event-agm',
      title: 'Annual General Meeting 2024',
      month: 'OCT',
      day: '27',
      time: '10:00 AM – 1:00 PM',
      date: 'Sunday, 27 October 2024',
      location: 'Samaj Bhavan, Bhuj',
      venueAddress: 'Main Auditorium, Samaj Bhavan, Near Jubilee Ground, Bhuj - Kutch 370001',
      organizer: 'Karobari Samiti Executive Body',
      contactPhone: '+91 2832 250123',
      imageUrl: 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
      description: 'Presentation of the annual audit report, sanctioning of educational scholarships for 2025, discussion on new girls hostel expansion, and open Q&A with Karobari office bearers.',
      schedule: [
        {'time': '10:00 AM', 'title': 'Welcome Prayer & President Opening Speech'},
        {'time': '10:45 AM', 'title': 'Presentation of Financial Audits & Welfare Accounts'},
        {'time': '11:45 AM', 'title': 'Sanction of 2025 Scholarship & Medical Budgets'},
        {'time': '12:30 PM', 'title': 'Open Member Discussion & Resolutions'},
      ],
    ),
    SamajEventItem(
      id: 'event-diwali',
      title: 'Diwali Sneh Milan & Family Get-Together',
      month: 'NOV',
      day: '03',
      time: '5:00 PM – 9:00 PM',
      date: 'Sunday, 03 November 2024',
      location: 'Central Ground, Bhuj',
      venueAddress: 'Kutch Leva Patel Convention Ground, Mirzapar Road, Bhuj 370040',
      organizer: 'Central Karobari Body',
      contactPhone: '+91 98251 11223',
      imageUrl: 'https://images.unsplash.com/photo-1576487248805-cf45f6bcc67f?auto=format&fit=crop&w=800&q=80',
      description: 'Annual Diwali Sneh Milan bringing all village mandals and global families together for new year blessings, sweet exchange, and honoring senior citizens.',
      schedule: [
        {'time': '05:00 PM', 'title': 'Nutan Varshabhinandan & Tilak Ceremony'},
        {'time': '06:15 PM', 'title': 'Felicitation of Community Elders & Pioneers'},
        {'time': '07:30 PM', 'title': 'Grand Community Feast (Mahaprasad)'},
      ],
    ),
    SamajEventItem(
      id: 'event-cricket',
      title: 'Samaj Cricket League 2024 Season 5',
      month: 'NOV',
      day: '16',
      time: '8:00 AM – 6:00 PM',
      date: 'Saturday, 16 November 2024',
      location: 'Sports Complex, Bhuj',
      venueAddress: 'SKLPS Sports Pavilion, Airport Ring Road, Bhuj',
      organizer: 'Yuva Sports Federation',
      contactPhone: '+91 98790 44556',
      imageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=800&q=80',
      description: '16 inter-village teams competing for the prestigious SKLPS Trophy. Live streaming on SKLPS YouTube channel with commentary in Gujarati.',
      schedule: [
        {'time': '08:00 AM', 'title': 'Trophy Inauguration & Captains Toss'},
        {'time': '09:00 AM', 'title': 'Group Stage Matches (Round 1 & 2)'},
        {'time': '02:30 PM', 'title': 'Semi-Finals & Final Clash'},
        {'time': '05:30 PM', 'title': 'Presentation Ceremony by Chief Guest'},
      ],
    ),
    SamajEventItem(
      id: 'event-medical',
      title: 'Mega Health & Blood Donation Drive',
      month: 'NOV',
      day: '24',
      time: '9:00 AM – 3:00 PM',
      date: 'Sunday, 24 November 2024',
      location: 'Community Hall, Surat',
      venueAddress: 'Leva Patel Community Center, Katargam, Surat 395004',
      organizer: 'Arogya Samiti & Red Cross',
      contactPhone: '+91 98253 44556',
      imageUrl: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=800&q=80',
      description: 'Free multispeciality consultation including cardiology, ophthalmology, dental, diabetes screening and voluntary blood donation.',
      schedule: [
        {'time': '09:00 AM', 'title': 'Doctor Registration & Token Distribution'},
        {'time': '10:00 AM', 'title': 'Blood Donation Inauguration'},
        {'time': '02:00 PM', 'title': 'Health Kit & Medicine Distribution'},
      ],
    ),
    SamajEventItem(
      id: 'event-lagna',
      title: 'Samuh Lagna 2025 Registration Drive',
      month: 'DEC',
      day: '08',
      time: '10:00 AM – 4:00 PM',
      date: 'Sunday, 08 December 2024',
      location: 'Leva Patel Boarding, Bhuj',
      venueAddress: 'Near Bus Station, Bhuj - Kutch 370001',
      organizer: 'Samuh Lagna Samiti',
      contactPhone: '+91 2832 250126',
      imageUrl: 'https://images.unsplash.com/photo-1583939003579-730e3918a45a?auto=format&fit=crop&w=800&q=80',
      description: 'Helpdesk and registration counter for couples intending to participate in the upcoming 32nd Samuh Lagna Mahotsav scheduled for February 2025.',
      schedule: [
        {'time': '10:00 AM', 'title': 'Helpdesk Opens for Document Verification'},
        {'time': '01:00 PM', 'title': 'Counseling & Guidance Session'},
        {'time': '03:30 PM', 'title': 'Registration Confirmation Slip Issuance'},
      ],
    ),
    SamajEventItem(
      id: 'event-conclave',
      title: 'Yuva Leadership & Career Conclave',
      month: 'DEC',
      day: '22',
      time: '9:30 AM – 5:00 PM',
      date: 'Sunday, 22 December 2024',
      location: 'Kutch University Hall',
      venueAddress: 'Main Auditorium, KSKV Kutch University, Mundra Road, Bhuj',
      organizer: 'Yuva Mandal & Global Mentors',
      contactPhone: '+91 98254 77889',
      imageUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=800&q=80',
      description: 'One-day flagship conclave featuring global keynote speakers, startup founders from our community, career masterclasses, and networking opportunities.',
      schedule: [
        {'time': '09:30 AM', 'title': 'Keynote: Entrepreneurship in the Digital Era'},
        {'time': '11:30 AM', 'title': 'Overseas Education & Visa Guidance Panel'},
        {'time': '02:00 PM', 'title': 'Startup Pitching & Angel Investment Circle'},
        {'time': '04:00 PM', 'title': '1-on-1 Mentor Breakout Sessions'},
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getCategoryForEvent(SamajEventItem ev) {
    if (ev.id.contains('garba') || ev.id.contains('diwali')) return 'Cultural';
    if (ev.id.contains('agm')) return 'Meetings';
    if (ev.id.contains('cricket')) return 'Sports';
    if (ev.id.contains('medical')) return 'Seva & Health';
    if (ev.id.contains('conclave') || ev.id.contains('lagna')) return 'Youth';
    return 'Cultural';
  }

  List<SamajEventItem> get _filteredEvents {
    return allEvents.where((ev) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          ev.title.toLowerCase().contains(query) ||
          ev.location.toLowerCase().contains(query) ||
          ev.venueAddress.toLowerCase().contains(query) ||
          ev.organizer.toLowerCase().contains(query);

      final cat = _getCategoryForEvent(ev);
      final matchesCategory = _selectedCategory == 'All' || cat == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _navigateToDetails(SamajEventItem ev) {
    Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: ev);
  }

  @override
  Widget build(BuildContext context) {
    final events = _filteredEvents;

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. CATEGORY FILTER CHIPS ====================
          //_buildCategoryChips(context),

          // ==================== 3. EVENTS LIST ====================
          Expanded(
            child: events.isEmpty
                ? _buildEmptyState(context)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
                    itemCount: events.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return _buildEventCard(context, events[index]);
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
                        'Upcoming Events',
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
              //       hintText: 'Search event, venue, or city...',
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

  // ==================== EVENT CARD ====================
  Widget _buildEventCard(BuildContext context, SamajEventItem ev) {
    final catTag = _getCategoryForEvent(ev);

    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => _navigateToDetails(ev),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Cover Image with Date Badge & Category Tag
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                    child: Image.network(
                      ev.imageUrl,
                      height: 155,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        height: 155,
                        color: context.primary.withValues(alpha: 0.12),
                        child: Center(child: Icon(Icons.event_rounded, size: 48, color: context.primary)),
                      ),
                    ),
                  ),

                  // Gradient overlay on image bottom
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                        gradient: LinearGradient(colors: [Colors.black.withValues(alpha: 0.0), Colors.black.withValues(alpha: 0.45)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                      ),
                    ),
                  ),

                  // Date Badge (Top Left)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: context.card,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 6, offset: const Offset(0, 2))],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            ev.month,
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.primary),
                          ),
                          Text(
                            ev.day,
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.1),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Category Pill (Top Right)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(8)),
                      child: Text(
                        catTag.toUpperCase(),
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.onPrimary, letterSpacing: 0.6),
                      ),
                    ),
                  ),
                ],
              ),

              // Details Body
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ev.title,
                      style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.25),
                    ),
                    const SizedBox(height: 8),

                    // Time & Date Row
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded, size: 15, color: context.textSecondary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text('${ev.date} · ${ev.time}', style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    // Location Row
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined, size: 15, color: context.primary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            ev.location,
                            style: TextStyle(fontSize: 12.5, color: context.textPrimary, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Bottom Action Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            ev.organizer,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 11.5, color: context.textSecondary),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View Details',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.primary),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_forward_rounded, size: 13, color: context.primary),
                            ],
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
              child: Icon(Icons.event_busy_rounded, size: 44, color: context.accentYellow),
            ),
            const SizedBox(height: 16),
            Text(
              'No events found',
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
