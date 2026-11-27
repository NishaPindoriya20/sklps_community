import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';
import '../../core/services/session_manager.dart';

class SamajEventItem {
  final String id;
  final String title;
  final String month;
  final String day;
  final String time;
  final String date;
  final String location;
  final String venueAddress;
  final String organizer;
  final String contactPhone;
  final String imageUrl;
  final String description;
  final List<Map<String, String>> schedule;

  const SamajEventItem({
    required this.id,
    required this.title,
    required this.month,
    required this.day,
    required this.time,
    required this.date,
    required this.location,
    required this.venueAddress,
    required this.organizer,
    required this.contactPhone,
    required this.imageUrl,
    required this.description,
    required this.schedule,
  });
}

class EventDetailsScreen extends StatefulWidget {
  final SamajEventItem event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  bool _isRegistered = false;
  int _attendeeCount = 2;

  void _openRegistrationDialog() {
    final nameCtrl = TextEditingController(text: SessionManager.userName);
    final phoneCtrl = TextEditingController(text: SessionManager.userMobile ?? '+91 98250 12345');
    int attendees = _attendeeCount;
    bool needDinnerCoupons = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(left: 22, right: 22, top: 18, bottom: MediaQuery.of(ctx).viewInsets.bottom + 28),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                          child: Icon(Icons.confirmation_number_outlined, color: context.primary, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Event RSVP & Pass',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                              ),
                              Text(
                                widget.event.title,
                                style: TextStyle(fontSize: 12.5, color: context.textSecondary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Divider(color: context.border),
                    const SizedBox(height: 14),

                    Text(
                      'Primary Member Name',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: nameCtrl,
                      style: TextStyle(color: context.textPrimary),
                      decoration: InputDecoration(
                        fillColor: context.inputBg,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: context.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      'Contact Mobile',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: context.textSecondary),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      style: TextStyle(color: context.textPrimary),
                      decoration: InputDecoration(
                        fillColor: context.inputBg,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: context.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Number of family members counter
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Family Members Attending',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                            ),
                            Text('Includes children and elders', style: TextStyle(fontSize: 12, color: context.textSecondary)),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(onPressed: attendees > 1 ? () => setModalState(() => attendees--) : null, icon: const Icon(Icons.remove_circle_outline), color: context.primary),
                            Text(
                              '$attendees',
                              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary),
                            ),
                            IconButton(onPressed: attendees < 10 ? () => setModalState(() => attendees++) : null, icon: const Icon(Icons.add_circle_outline), color: context.primary),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Material(
                      type: MaterialType.transparency,
                      child: CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: needDinnerCoupons,
                        activeColor: context.primary,
                        title: Text(
                          'Include Mahaprasad / Dinner Coupons',
                          style: TextStyle(fontSize: 13.5, color: context.textPrimary, fontWeight: FontWeight.w500),
                        ),
                        onChanged: (val) => setModalState(() => needDinnerCoupons = val ?? true),
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        setState(() {
                          _isRegistered = true;
                          _attendeeCount = attendees;
                        });
                        _showPassGeneratedDialog(attendees);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.primary,
                        foregroundColor: context.onPrimary,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Confirm RSVP & Generate Pass', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showPassGeneratedDialog(int count) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(color: context.successBg, shape: BoxShape.circle),
              child: Icon(Icons.check_circle_rounded, color: context.success, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              'RSVP Confirmed!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
            ),
            const SizedBox(height: 6),
            Text('Pass generated for $count attendees.', style: TextStyle(fontSize: 13.5, color: context.textSecondary)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.inputBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.border),
              ),
              child: Column(
                children: [
                  Icon(Icons.qr_code_2_rounded, size: 90, color: context.textPrimary),
                  const SizedBox(height: 8),
                  Text(
                    'PASS REF: SKLPS-EVT-${DateTime.now().millisecondsSinceEpoch % 100000}',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.primary, letterSpacing: 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.primary,
                foregroundColor: context.onPrimary,
                minimumSize: const Size.fromHeight(44),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;

    return Scaffold(
      backgroundColor: context.bg,
      body: CustomScrollView(
        slivers: [
          // Collapsible Image Header
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: context.primary,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.4), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () => AppLauncherService.openWebUrl(context, 'https://sklps.org/events/${event.id}', title: event.title),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.4), shape: BoxShape.circle),
                  child: const Icon(Icons.share_rounded, color: Colors.white, size: 18),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    event.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: context.primary),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)]),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Event Body
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Tag & Organizer
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          '${event.month} ${event.day}',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.accentYellow),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(event.organizer, style: TextStyle(fontSize: 13, color: context.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Title
                  Text(
                    event.title,
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                  ),
                  const SizedBox(height: 18),

                  // Info Card (Time & Venue)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: context.border),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: context.accentYellowBg, borderRadius: BorderRadius.circular(10)),
                              child: Icon(Icons.access_time_rounded, color: context.accentYellow, size: 20),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    event.date,
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                                  ),
                                  Text(event.time, style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: context.errorBg, borderRadius: BorderRadius.circular(10)),
                              child: Icon(Icons.location_on_rounded, color: context.primary, size: 20),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    event.location,
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                                  ),
                                  Text(event.venueAddress, style: TextStyle(fontSize: 12, color: context.textSecondary)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // About Event
                  Text(
                    'About This Event',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  Text(event.description, style: TextStyle(fontSize: 14.5, height: 1.5, color: context.textSecondary)),

                  const SizedBox(height: 24),

                  // Program Schedule
                  Text(
                    'Event Program Schedule',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  ...event.schedule.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: context.inputBg, borderRadius: BorderRadius.circular(8)),
                            child: Text(
                              item['time']!,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.primary),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item['title']!,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: context.textPrimary),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  // Contact Coordinator
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => AppLauncherService.makePhoneCall(context, event.contactPhone, recipientName: event.organizer),
                          icon: const Icon(Icons.call, size: 16),
                          label: const Text('Call Helpdesk'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: context.primary,
                            side: BorderSide(color: context.primary),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: Container(
      //   padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      //   decoration: BoxDecoration(
      //     color: context.card,
      //     border: Border(top: BorderSide(color: context.border)),
      //   ),
      //   child: ElevatedButton.icon(
      //     onPressed: _openRegistrationDialog,
      //     icon: Icon(_isRegistered ? Icons.check_circle_rounded : Icons.confirmation_number_rounded, size: 18),
      //     label: Text(
      //       _isRegistered ? 'RSVP Confirmed ($_attendeeCount Passes)' : 'RSVP & Register Family',
      //       style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      //     ),
      //     style: ElevatedButton.styleFrom(
      //       backgroundColor: _isRegistered ? context.success : context.primary,
      //       foregroundColor: Colors.white,
      //       minimumSize: const Size.fromHeight(48),
      //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      //     ),
      //   ),
      // ),
    );
  }
}
