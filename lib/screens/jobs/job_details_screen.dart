import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';
import '../../core/services/session_manager.dart';
import 'samaj_job_model.dart';

class JobDetailsScreen extends StatefulWidget {
  final SamajJob job;

  const JobDetailsScreen({
    super.key,
    required this.job,
  });

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = SessionManager.isJobSaved(widget.job.id);
  }

  void _toggleBookmark() async {
    final saved = await SessionManager.toggleSavedJob(widget.job.id);
    if (!mounted) return;
    setState(() {
      _isBookmarked = saved;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked
              ? 'Job saved to your bookmarks!'
              : 'Job removed from bookmarks.',
        ),
        backgroundColor: context.primary,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _shareJob() {
    AppLauncherService.openWebUrl(
      context,
      'https://sklps.org/jobs/${widget.job.id}',
      title: 'Share Job Opening: ${widget.job.title}',
    );
  }

  void _callRecruiter() {
    AppLauncherService.makePhoneCall(
      context,
      widget.job.contactPhone,
      recipientName: '${widget.job.contactPerson} (${widget.job.company})',
    );
  }

  void _emailRecruiter() {
    AppLauncherService.sendEmail(
      context,
      widget.job.contactEmail,
      subject: 'Application for ${widget.job.title} - ${SessionManager.userName}',
    );
  }

  void _showApplyModal() {
    final nameCtrl = TextEditingController(text: SessionManager.userName);
    final phoneCtrl = TextEditingController(
      text: SessionManager.userMobile ?? '+91 98250 12345',
    );
    final noteCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 28,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Apply for ${widget.job.title}',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: context.textPrimary,
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Company: ${widget.job.company}',
                style: TextStyle(fontSize: 13, color: context.textSecondary),
              ),
              const SizedBox(height: 16),

              // Full Name
              Text(
                'Applicant Name',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: context.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: nameCtrl,
                style: TextStyle(color: context.textPrimary),
                decoration: InputDecoration(
                  fillColor: context.inputBg,
                  filled: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.border),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Mobile Number
              Text(
                'Contact Mobile',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: context.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                style: TextStyle(color: context.textPrimary),
                decoration: InputDecoration(
                  fillColor: context.inputBg,
                  filled: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.border),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Brief Note
              Text(
                'Note / Relevant Experience',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: context.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: noteCtrl,
                maxLines: 2,
                style: TextStyle(color: context.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Mention your education or prior accounting work...',
                  hintStyle: TextStyle(fontSize: 13, color: context.textHint),
                  fillColor: context.inputBg,
                  filled: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.border),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Submit Button
              ElevatedButton(
                onPressed: () async {
                  await SessionManager.applyToJob(widget.job.id);
                  if (!mounted) return;
                  Navigator.pop(ctx);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '🎉 Application submitted to ${widget.job.company}! Track it under My Applications.',
                      ),
                      backgroundColor: context.success,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.primary,
                  foregroundColor: context.onPrimary,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Submit Application',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;

    return Scaffold(
      backgroundColor: context.bg,
      body: Stack(
        children: [
          // ==================== SCROLLABLE CONTENT ====================
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Curved Maroon Top Header
                _buildHeader(context),

                // 2. Overlapping Top Job Overview Card
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 0),
                  child: Transform.translate(
                    offset: const Offset(0, -36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildTopOverviewCard(context, job),
                        const SizedBox(height: 16),
                        _buildDescriptionCard(context, job),
                        const SizedBox(height: 16),
                        _buildQualificationsCard(context, job),
                        const SizedBox(height: 16),
                        _buildAboutCompanyCard(context, job),
                        const SizedBox(height: 16),
                        _buildRecruiterCard(context, job),
                        const SizedBox(height: 100), // Space for fixed bottom bar
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================== FIXED BOTTOM ACTION BAR ====================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomActionBar(context),
          ),
        ],
      ),
    );
  }

  // ==================== 1. TOP HEADER ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 56),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back Button
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: context.surface.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back,
                  color: context.onPrimary,
                  size: 20,
                ),
              ),
            ),

            // Screen Title
            Text(
              'Job Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: context.onPrimary,
                fontFamily: 'serif',
              ),
            ),

            // Action Buttons: Bookmark & Share
            Row(
              children: [
                GestureDetector(
                  onTap: _toggleBookmark,
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: context.surface.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: context.onPrimary,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _shareJob,
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: context.surface.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.share_rounded,
                      color: context.onPrimary,
                      size: 19,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 2. OVERLAPPING OVERVIEW CARD ====================
  Widget _buildTopOverviewCard(BuildContext context, SamajJob job) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: context.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon + Title & Company Row
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: context.accentYellowBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  job.icon,
                  color: context.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: context.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      job.company,
                      style: TextStyle(
                        fontSize: 14,
                        color: context.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // 2x2 Grid: Location, Employment, Salary, Experience
          Row(
            children: [
              Expanded(
                child: _buildInfoGridItem(
                  context,
                  label: 'Location',
                  value: job.location,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoGridItem(
                  context,
                  label: 'Employment',
                  value: job.jobType,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildInfoGridItem(
                  context,
                  label: 'Salary',
                  value: job.salary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoGridItem(
                  context,
                  label: 'Experience',
                  value: job.experience,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoGridItem(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: context.inputBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.border.withValues(alpha: 0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: context.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== 3. JOB DESCRIPTION CARD ====================
  Widget _buildDescriptionCard(BuildContext context, SamajJob job) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Job Description',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            job.description,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: context.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== 4. QUALIFICATIONS & SKILLS CARD ====================
  Widget _buildQualificationsCard(BuildContext context, SamajJob job) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Qualifications & Skills',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 14),

          // Checkmark items
          ...job.requirements.map((req) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: context.accentYellow,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      req,
                      style: TextStyle(
                        fontSize: 14,
                        color: context.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 6),

          // Skills Pill Row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: job.skills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: context.accentYellowBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  skill,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: context.accentYellow,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ==================== 5. ABOUT COMPANY CARD ====================
  Widget _buildAboutCompanyCard(BuildContext context, SamajJob job) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Company',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            job.aboutCompany,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: context.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== 6. RECRUITER CARD ====================
  Widget _buildRecruiterCard(BuildContext context, SamajJob job) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recruiter',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              // Avatar with circle border
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: context.border),
                ),
                child: ClipOval(
                  child: job.recruiterAvatar != null
                      ? Image.network(
                          job.recruiterAvatar!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _buildAvatarFallback(context, job),
                        )
                      : _buildAvatarFallback(context, job),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.contactPerson,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: context.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${job.contactEmail} · ${job.contactPhone}',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: context.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarFallback(BuildContext context, SamajJob job) {
    return Container(
      color: context.primary.withValues(alpha: 0.1),
      child: Center(
        child: Text(
          job.contactPerson.isNotEmpty ? job.contactPerson[0] : 'S',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: context.primary,
          ),
        ),
      ),
    );
  }

  // ==================== 7. FIXED BOTTOM ACTION BAR ====================
  Widget _buildBottomActionBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: context.card,
        border: Border(top: BorderSide(color: context.border, width: 1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Phone Button (Outlined Maroon)
            GestureDetector(
              onTap: _callRecruiter,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: context.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.primary, width: 1.2),
                ),
                child: Icon(Icons.call, color: context.primary, size: 20),
              ),
            ),
            const SizedBox(width: 10),

            // Email Button (Outlined Maroon)
            GestureDetector(
              onTap: _emailRecruiter,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: context.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.primary, width: 1.2),
                ),
                child: Icon(Icons.email_outlined, color: context.primary, size: 20),
              ),
            ),
            const SizedBox(width: 12),

            // "Apply Now" or "Applied" Button
            Builder(builder: (context) {
              final isApplied = SessionManager.isJobApplied(widget.job.id);
              return Expanded(
                child: ElevatedButton.icon(
                  onPressed: isApplied ? null : _showApplyModal,
                  icon: Icon(
                    isApplied ? Icons.check_circle_rounded : Icons.send_rounded,
                    size: 18,
                  ),
                  label: Text(
                    isApplied ? 'Applied ✓' : 'Apply Now',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isApplied ? context.success : context.primary,
                    foregroundColor: isApplied ? Colors.white : context.onPrimary,
                    disabledBackgroundColor: context.successBg,
                    disabledForegroundColor: context.success,
                    minimumSize: const Size.fromHeight(48),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
