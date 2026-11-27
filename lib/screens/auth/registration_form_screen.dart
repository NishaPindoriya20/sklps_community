import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/session_manager.dart';

/// Mandatory Registration Form Screen for New Users.
/// Captures all official Samaj census fields as specified in the official Gujarati form screenshots:
/// 1. વ્યક્તિગત માહિતી (Personal Information)
/// 2. શૈક્ષણિક માહિતી (Educational Information)
/// 3. વ્યાવસાયિક માહિતી (Occupational Information)
/// 4. મુખ્ય કામગીરી વર્ગીકરણ (Primary Work Categories A to J)
/// 5. ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરવું * (Suvidha Card Upload)
class RegistrationFormScreen extends StatefulWidget {
  const RegistrationFormScreen({super.key});

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();

  // ==================== 1. વ્યક્તિગત માહિતી (Personal Information) ====================
  final TextEditingController _fullNameController = TextEditingController(text: 'રોહન મહેન્દ્ર પટેલ');
  final TextEditingController _dobController = TextEditingController(text: '14/08/1994');
  String _selectedGender = 'પુરુષ'; // સ્ત્રી / પુરુષ
  final TextEditingController _mobileController = TextEditingController(text: '98250 43145');
  final TextEditingController _nativeVillageController = TextEditingController(text: 'માધાપર');
  String _selectedResidenceType = 'મૂળ ગામમાં'; // મૂળ ગામમાં / ભુજમાં / દેશમાં અન્ય શહેરમાં / વિદેશમાં
  final TextEditingController _outsideResidenceController = TextEditingController();

  // ==================== 2. શૈક્ષણિક માહિતી (Educational Information) ====================
  final Set<String> _selectedQualifications = {'ગ્રેજ્યુએશન'};
  final TextEditingController _otherQualificationController = TextEditingController();
  final TextEditingController _fieldOfStudyController = TextEditingController(text: 'Commerce / B.Com');
  final TextEditingController _specialCoursesController = TextEditingController(text: 'Tally Prime, Digital Accounting');

  // ==================== 3. વ્યાવસાયિક માહિતી (Occupational Information) ====================
  String _selectedCurrentOccupation = 'પોતાનો વ્યવસાય / વેપાર';
  final TextEditingController _jobTitleController = TextEditingController(text: 'વેપારી / Store Owner');
  final TextEditingController _companyNameController = TextEditingController(text: 'શ્રી પટેલ ટ્રેડર્સ');
  final TextEditingController _workLocationController = TextEditingController(text: 'ભુજ - કચ્છ');

  // ==================== 4. મુખ્ય કામગીરી વર્ગીકરણ (Categories A to J) ====================
  String _selectedWorkCategory = 'C. વેપાર / બિઝનેસ';
  String _selectedWorkRole = 'કરિયાણું / જનરલ સ્ટોર';
  final TextEditingController _workRoleOtherController = TextEditingController();

  // ==================== 5. ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરવું * ====================
  String? _selectedSuvidhaFileName = 'suvidha_card_rohan_patel.jpg';
  String _suvidhaCardNumber = 'SV-2025-4921';

  // Options & Categories definition
  static const List<String> residenceTypes = ['મૂળ ગામમાં', 'ભુજમાં', 'દેશમાં અન્ય શહેરમાં', 'વિદેશમાં'];

  static const List<String> qualificationsList = ['ધોરણ ૧૦', 'ધોરણ ૧૨', 'ITI / ટેકનીકલ કોર્સ', 'ડીપ્લોમા', 'ગ્રેજ્યુએશન', 'પોસ્ટ ગ્રેજ્યુએશન', 'પ્રોફેસનલ ડીગ્રી', 'અન્ય'];

  static const List<String> currentOccupationsList = [
    'સરકારી નોકરી',
    'ખાનગી નોકરી',
    'પોતાનો વ્યવસાય / વેપાર',
    'ખેતી',
    'પશુપાલન',
    'કોન્ટ્રાક્ટર / કન્સ્ટ્રકશન',
    'મેન્યુફેક્ચરિંગ / ઉદ્યોગ',
    'દુકાન / ટ્રેડિંગ',
    'પ્રોફેશનલ સેવા',
    'ફ્રીલાન્સ / સ્વરોજગાર',
    'વિદેશમાં નોકરી / વ્યવસાય',
    'વિદ્યાર્થી',
    'નોકરીની શોધમાં',
    'હાલમાં કોઈ કામ નથી',
    'નિવૃત્ત',
    'ગૃહ આધારિત / ઘરેથી કામ',
    'અન્ય',
  ];

  static const Map<String, List<String>> occupationCategories = {
    'A. સરકારી / જાહેર ક્ષેત્ર': [
      'સરકારી અધિકારી',
      'ક્લાર્ક / ઓફિસ સ્ટાફ',
      'શિક્ષક / પ્રોફેસર',
      'પોલીસ',
      'આર્મી / નેવી / એરફોર્સ',
      'રેલવે',
      'પોસ્ટ વિભાગ',
      'આરોગ્ય વિભાગ',
      'પંચાયત / ગ્રામ સેવા',
      'વીજળી વિભાગ',
      'અન્ય સરકારી સેવા',
    ],
    'B. ખાનગી નોકરી': [
      'એકાઉન્ટન્ટ',
      'HR / Administration',
      'Sales / Marketing',
      'IT / Software',
      'Banking / Finance',
      'Insurance',
      'Hospital / Healthcare',
      'Pharma / Medical Representative',
      'Hotel / Restaurant',
      'Security',
      'Delivery',
      'અન્ય',
    ],
    'C. વેપાર / બિઝનેસ': [
      'કરિયાણું / જનરલ સ્ટોર',
      'કપડાં / ગારમેન્ટ',
      'જ્વેલર્સ / સોનાચાંદી',
      'મોબાઇલ / ઇલેક્ટ્રોનિક્સ',
      'હાર્ડવેર / બિલ્ડિંગ મટિરિયલ',
      'મેડિકલ સ્ટોર',
      'ઓટો પાર્ટ્સ',
      'ગેરેજ / ઓટોમોબાઇલ',
      'હોટેલ / રેસ્ટોરન્ટ',
      'કેટરિંગ',
      'ટ્રાવેલ / ટુરિઝમ',
      'ટ્રાન્સપોર્ટ',
      'રિયલ એસ્ટેટ',
      'કન્સ્ટ્રકશન બિઝનેસ',
      'ઈ-કોમર્સ / ઓનલાઈન બિઝનેસ',
      'અન્ય વેપાર',
    ],
    'D. ખેતી અને ગ્રામ્ય વ્યવસાય': [
      'ખેડૂત',
      'ખેતમજૂર',
      'બાગાયત',
      'શાકભાજી / ફળની ખેતી',
      'ઓર્ગેનિક ખેતી',
      'નર્સરી',
      'પશુપાલન',
      'ડેરી / દૂધ વ્યવસાય',
      'ગૌશાળા',
      'કૃષિ આધારિત વ્યવસાય',
      'કૃષિ મશીનરી સેવા',
      'અન્ય',
    ],
    'E. ઉદ્યોગ / મેન્યુફેક્ચરિંગ': [
      'નાના ઉદ્યોગ',
      'મેન્યુફેક્ચરિંગ યુનિટ',
      'ફેક્ટરી',
      'ફૂડ પ્રોસેસિંગ',
      'ટેક્સટાઇલ / ગારમેન્ટ',
      'પ્લાસ્ટિક / પેકેજિંગ',
      'મેટલ / ફેબ્રિકેશન',
      'કેમિકલ / ફાર્મા',
      'સિરામિક / મિનરલ',
      'અન્ય ઉદ્યોગ',
    ],
    'F. કન્સ્ટ્રક્શન / ટેકનિકલ કામ': [
      'કોન્ટ્રાક્ટર',
      'સિવિલ એન્જિનિયર',
      'આર્કિટેક્ટ',
      'બિલ્ડર',
      'સુપરવાઇઝર',
      'મિસ્ત્રી',
      'સુથાર / Carpenter',
      'ઇલેક્ટ્રિશિયન',
      'પ્લમ્બર',
      'વેલ્ડર',
      'પેઇન્ટર',
      'ટાઇલ્સ / માર્બલ કામ',
      'AC / Refrigeration Technician',
      'અન્ય ટેકનિકલ કામ',
    ],
    'G. વાહન / ટ્રાન્સપોર્ટ': [
      'ટ્રક ડ્રાઇવર',
      'બસ ડ્રાઇવર',
      'કાર / ટેક્સી ડ્રાઇવર',
      'ઓટો રિક્ષા ડ્રાઇવર',
      'ટ્રેક્ટર ડ્રાઇવર',
      'હેવી વ્હીકલ ડ્રાઇવર',
      'ટ્રાન્સપોર્ટ વ્યવસાય',
      'લોજિસ્ટિક્સ',
      'ડિલિવરી સર્વિસ',
      'અન્ય',
    ],
    'H. પ્રોફેશનલ સેવા': [
      'ડૉક્ટર',
      'ડેન્ટિસ્ટ',
      'નર્સ',
      'ફિઝિયોથેરાપિસ્ટ',
      'ફાર્માસિસ્ટ',
      'લેબ ટેકનિશિયન',
      'CA',
      'વકીલ',
      'CS',
      'એન્જિનિયર',
      'આર્કિટેક્ટ',
      'IT Professional',
      'Software Developer',
      'Consultant',
      'અન્ય Professional',
    ],
    'I. શિક્ષણ / તાલીમ': ['શાળા શિક્ષક', 'કોલેજ પ્રોફેસર', 'ટ્યુશન / કોચિંગ', 'Competitive Exam Coaching', 'Skill Trainer', 'Computer Trainer', 'Music / Art Teacher', 'અન્ય'],
    'J. કારીગર / સ્વરોજગાર': [
      'દરજી / Tailor',
      'નાઈ / Hairdresser',
      'કાર્પેન્ટર',
      'મિકેનિક',
      'મોબાઇલ રિપેરિંગ',
      'કમ્પ્યુટર રિપેરિંગ',
      'ફોટોગ્રાફર',
      'Videographer',
      'ઇવેન્ટ / ડેકોરેશન',
      'રસોઇયા',
      'ઘર આધારિત ખાદ્ય વ્યવસાય',
      'હસ્તકલા / કારીગરી',
      'અન્ય',
    ],
  };

  @override
  void dispose() {
    _fullNameController.dispose();
    _dobController.dispose();
    _mobileController.dispose();
    _nativeVillageController.dispose();
    _outsideResidenceController.dispose();
    _otherQualificationController.dispose();
    _fieldOfStudyController.dispose();
    _specialCoursesController.dispose();
    _jobTitleController.dispose();
    _companyNameController.dispose();
    _workLocationController.dispose();
    _workRoleOtherController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Date Picker
  Future<void> _selectDateOfBirth() async {
    final DateTime initial = DateTime(1994, 8, 14);
    final DateTime first = DateTime(1930);
    final DateTime last = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: context.primary, onPrimary: context.onPrimary, surface: context.card, onSurface: context.textPrimary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formatted = picked.day.toString().padLeft(2, '0') + '/' + picked.month.toString().padLeft(2, '0') + '/' + picked.year.toString();
      setState(() {
        _dobController.text = formatted;
      });
    }
  }

  // Upload Suvidha Card Modal
  void _openUploadCardModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(height: 16),
                Text(
                  'ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરો',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.textPrimary),
                ),
                const SizedBox(height: 6),
                Text('Upload 1 supported file (JPG, PNG or PDF). Max 10 MB.', style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
                const SizedBox(height: 20),
                Material(
                  type: MaterialType.transparency,
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                      child: Icon(Icons.credit_card_rounded, color: context.primary),
                    ),
                    title: const Text('Use Official SKLPS Suvidha Card (SV-2025-4921)'),
                    subtitle: const Text('Verified Member Digital ID Card'),
                    trailing: Icon(Icons.check_circle_rounded, color: context.success),
                    onTap: () {
                      setState(() {
                        _selectedSuvidhaFileName = 'sklps_suvidha_card_SV2025_4921.jpg';
                        _suvidhaCardNumber = 'SV-2025-4921';
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ),
                const Divider(),
                Material(
                  type: MaterialType.transparency,
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: context.tertiary.withValues(alpha: 0.18), shape: BoxShape.circle),
                      child: Icon(Icons.camera_alt_rounded, color: context.primary),
                    ),
                    title: const Text('Take Photo from Camera'),
                    subtitle: const Text('Capture photo of your physical card'),
                    onTap: () {
                      setState(() {
                        _selectedSuvidhaFileName = 'camera_photo_suvidha.jpg';
                        _suvidhaCardNumber = 'SV-2025-8842';
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ),
                Material(
                  type: MaterialType.transparency,
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), shape: BoxShape.circle),
                      child: Icon(Icons.photo_library_rounded, color: context.primary),
                    ),
                    title: const Text('Choose from Gallery / Files'),
                    subtitle: const Text('Select photo or document from storage'),
                    onTap: () {
                      setState(() {
                        _selectedSuvidhaFileName = 'gallery_suvidha_doc.jpg';
                        _suvidhaCardNumber = 'SV-2025-8842';
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Submit and Navigate to OTP Screen
  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: const Text('કૃપા કરીને બધા ફરજિયાત પ્રશ્નો ભરો. (Please fill all mandatory fields)'), backgroundColor: context.error, behavior: SnackBarBehavior.floating));
      return;
    }

    if (_selectedQualifications.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: const Text('કૃપા કરીને ઓછામાં ઓછી એક શૈક્ષણિક લાયકાત પસંદ કરો.'), backgroundColor: context.error, behavior: SnackBarBehavior.floating));
      return;
    }

    if (_selectedSuvidhaFileName == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરવું ફરજિયાત છે.'), backgroundColor: context.error, behavior: SnackBarBehavior.floating));
      return;
    }

    // Package complete registration data
    final Map<String, dynamic> registrationPayload = {
      'name': _fullNameController.text.trim(),
      'dob': _dobController.text.trim(),
      'gender': _selectedGender,
      'mobile': '+91 ' + _mobileController.text.trim(),
      'village': _nativeVillageController.text.trim(),
      'residenceType': _selectedResidenceType,
      'outsideResidence': _outsideResidenceController.text.trim(),
      'qualifications': _selectedQualifications.toList(),
      'fieldOfStudy': _fieldOfStudyController.text.trim(),
      'specialCourses': _specialCoursesController.text.trim(),
      'currentOccupationStatus': _selectedCurrentOccupation,
      'jobTitle': _jobTitleController.text.trim(),
      'companyOrShopName': _companyNameController.text.trim(),
      'workLocation': _workLocationController.text.trim(),
      'workCategory': _selectedWorkCategory,
      'workRole': _selectedWorkRole,
      'workRoleOther': _workRoleOtherController.text.trim(),
      'suvidhaCardNumber': _suvidhaCardNumber,
      'suvidhaCardUrl': 'https://images.unsplash.com/photo-1589330694653-dad6ef0140be?auto=format&fit=crop&w=800&q=80',
      'registeredOn': 'Today',
      'status': 'Verified',
    };

    // Navigates directly to OTP Verification Screen as mandated for new user flow
    Navigator.pushNamed(
      context,
      AppRoutes.numberVerify,
      arguments: {'mobile': _mobileController.text.trim(), 'name': _fullNameController.text.trim(), 'isLogin': false, 'registrationData': registrationPayload},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.primary,
        foregroundColor: context.onPrimary,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: context.onPrimary.withValues(alpha: 0.8)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              'સમાજ સભ્ય નોંધણી ફોર્મ',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, letterSpacing: 0.3, color: context.onPrimary.withValues(alpha: 0.8)),
            ),
            Text('શ્રી કચ્છ કડવા લેવા પટેલ સમાજ', style: TextStyle(fontSize: 11, color: context.onPrimary.withValues(alpha: 0.8))),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // Top informative alert banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: context.tertiary.withValues(alpha: 0.18),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: context.primary, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'નવા સભ્ય તરીકે આ ફોર્મ ભરવું ફરજિયાત છે. વિગતો સબમિટ કર્યા પછી OTP ચકાસણી થશે.',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.primary),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Sections
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ==================== 1. વ્યક્તિગત માહિતી ====================
                    _buildSectionHeader(title: 'વ્યક્તિગત માહિતી', subtitle: 'Personal Information'),
                    const SizedBox(height: 12),

                    // પૂરું નામ
                    _buildTextCard(
                      title: 'પૂરું નામ *',
                      subtitle: 'Full Name',
                      hintText: 'Your answer / તમારું નામ લખો',
                      controller: _fullNameController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'પૂરું નામ દાખલ કરો' : null,
                    ),
                    const SizedBox(height: 14),

                    // જન્મ તારીખ
                    _buildDateCard(title: 'જન્મ તારીખ *', subtitle: 'Date of Birth (dd/mm/yyyy)', controller: _dobController, onTap: _selectDateOfBirth),
                    const SizedBox(height: 14),

                    // જાતી
                    _buildRadioGroupCard(title: 'જાતી *', subtitle: 'Gender', options: const ['સ્ત્રી', 'પુરુષ'], selected: _selectedGender, onChanged: (val) => setState(() => _selectedGender = val)),
                    const SizedBox(height: 14),

                    // મોબાઇલ નંબર
                    _buildPhoneCard(
                      title: 'મોબાઇલ નંબર *',
                      subtitle: 'Mobile Number (for OTP verification)',
                      controller: _mobileController,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) return 'મોબાઇલ નંબર દાખલ કરો';
                        if (val.trim().length < 10) return '૧૦ અંકનો સાચો મોબાઇલ નંબર લખો';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),

                    // મૂળ ગામનું નામ
                    _buildTextCard(
                      title: 'મૂળ ગામનું નામ *',
                      subtitle: 'Native Village Name',
                      hintText: 'Your answer (દા.ત. માધાપર, સુખપર, મિરઝાપર)',
                      controller: _nativeVillageController,
                      validator: (val) => val == null || val.trim().isEmpty ? 'મૂળ ગામનું નામ દાખલ કરો' : null,
                    ),
                    const SizedBox(height: 14),

                    // રહેઠાણનો પ્રકાર
                    _buildRadioGroupCard(
                      title: 'રહેઠાણનો પ્રકાર *',
                      subtitle: 'Type of Residence',
                      options: residenceTypes,
                      selected: _selectedResidenceType,
                      onChanged: (val) => setState(() => _selectedResidenceType = val),
                    ),
                    const SizedBox(height: 14),

                    // જો ગામ બહાર અથવા વિદેશ રહેતા હોવ તો શહેર/સ્થળ કે દેશનું નામ
                    _buildTextCard(
                      title: 'જો ગામ બહાર અથવા વિદેશ રહેતા હોવ તો તમારા શહેર/સ્થળ કે દેશનું નામ લખો',
                      subtitle: 'City or Country if living outside village',
                      hintText: 'Your answer (દા.ત. ભુજ, સુરત, લંડન, નૈરોબી)',
                      controller: _outsideResidenceController,
                    ),
                    const SizedBox(height: 28),

                    // ==================== 2. શૈક્ષણિક માહિતી ====================
                    _buildSectionHeader(title: 'શૈક્ષણિક માહિતી', subtitle: 'Educational Information'),
                    const SizedBox(height: 12),

                    // શૈક્ષણિક લાયકાત (Multi Checkbox)
                    _buildCheckboxGroupCard(
                      title: 'શૈક્ષણિક લાયકાત *',
                      subtitle: 'Educational Qualification (Select all that apply)',
                      options: qualificationsList,
                      selected: _selectedQualifications,
                      onToggle: (item) {
                        setState(() {
                          if (_selectedQualifications.contains(item)) {
                            _selectedQualifications.remove(item);
                          } else {
                            _selectedQualifications.add(item);
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 14),

                    // અભ્યાસનું ક્ષેત્ર / મુખ્ય વિષય
                    _buildTextCard(
                      title: 'અભ્યાસનું ક્ષેત્ર / મુખ્ય વિષય',
                      subtitle: 'Field of Study / Main Subject',
                      hintText: 'Your answer (દા.ત. Commerce, Engineering, Arts)',
                      controller: _fieldOfStudyController,
                    ),
                    const SizedBox(height: 14),

                    // વિશેષ અભ્યાસ / કોર્સ / પ્રમાણપત્ર
                    _buildTextCard(
                      title: 'વિશેષ અભ્યાસ / કોર્સ / પ્રમાણપત્ર',
                      subtitle: 'Special Courses / Certifications',
                      hintText: 'Your answer (દા.ત. ITI, Computer, Tally)',
                      controller: _specialCoursesController,
                    ),
                    const SizedBox(height: 28),

                    // ==================== 3. વ્યાવસાયિક માહિતી ====================
                    _buildSectionHeader(title: 'વ્યાવસાયિક માહિતી', subtitle: 'Occupational Information'),
                    const SizedBox(height: 12),

                    // હાલમાં તમે શું કરો છો ?
                    _buildRadioGroupCard(
                      title: 'હાલમાં તમે શું કરો છો ? *',
                      subtitle: 'What are you currently doing?',
                      options: currentOccupationsList,
                      selected: _selectedCurrentOccupation,
                      onChanged: (val) => setState(() => _selectedCurrentOccupation = val),
                    ),
                    const SizedBox(height: 14),

                    // નોકરી / વ્યવસાયનું નામ
                    _buildTextCard(
                      title: 'નોકરી / વ્યવસાયનું નામ',
                      subtitle: 'Job Designation / Business Type',
                      hintText: 'Your answer (દા.ત. મેનેજર, દુકાનદાર, ખેડૂત)',
                      controller: _jobTitleController,
                    ),
                    const SizedBox(height: 14),

                    // કંપની / સંસ્થા / દુકાન / વ્યવસાયનું નામ
                    _buildTextCard(title: 'કંપની / સંસ્થા / દુકાન / વ્યવસાયનું નામ', subtitle: 'Company / Organization / Shop Name', hintText: 'Your answer', controller: _companyNameController),
                    const SizedBox(height: 14),

                    // કામનું સ્થળ (શહેર / ગામ)
                    _buildTextCard(
                      title: 'કામનું સ્થળ (શહેર / ગામ)',
                      subtitle: 'Work Location (City / Village)',
                      hintText: 'Your answer (દા.ત. ભુજ, અમદાવાદ, ગાંધીધામ)',
                      controller: _workLocationController,
                    ),
                    const SizedBox(height: 28),

                    // ==================== 4. મુખ્ય કામગીરી વર્ગીકરણ ====================
                    _buildSectionHeader(title: 'વ્યક્તિ હાલમાં જે મુખ્ય કામ કરે છે તેમાંથી યોગ્ય વિકલ્પ પસંદ કરવો.', subtitle: 'Primary Occupation Category & Specific Role'),
                    const SizedBox(height: 12),

                    // Category Selector
                    _buildCategoryAndRoleCard(),
                    const SizedBox(height: 28),

                    // ==================== 5. ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરવું * ====================
                    _buildSectionHeader(title: 'ઓળખ માટે સુવિધા કાર્ડ અપલોડ કરવું *', subtitle: 'Upload Suvidha Card for Identification'),
                    const SizedBox(height: 12),

                    _buildSuvidhaCardUploadBox(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Fixed Bottom Submission Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: BoxDecoration(
          color: context.card,
          border: Border(top: BorderSide(color: context.border)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, -3))],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: _handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.primary,
              foregroundColor: context.onPrimary,
              minimumSize: const Size.fromHeight(45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('Submit & Get OTP', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== UI BUILDER HELPERS ====================

  Widget _buildSectionHeader({required String title, required String subtitle}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.25), blurRadius: 8, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.onPrimary, height: 1.3),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11.5, color: context.tertiary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildCardWrapper({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: child,
    );
  }

  Widget _buildTextCard({required String title, required String subtitle, required String hintText, required TextEditingController controller, String? Function(String?)? validator}) {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller,
            style: TextStyle(fontSize: 14.5, color: context.textPrimary, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(fontSize: 13, color: context.textHint),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              fillColor: context.inputBg,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: context.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: context.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: context.primary, width: 1.5),
              ),
            ),
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneCard({required String title, required String subtitle, required TextEditingController controller, String? Function(String?)? validator}) {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: context.inputBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: context.border),
                ),
                child: Row(
                  children: [
                    const Text('🇮🇳', style: TextStyle(fontSize: 15)),
                    const SizedBox(width: 4),
                    Text(
                      '+91',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  style: TextStyle(fontSize: 14.5, color: context.textPrimary, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: '10-digit number',
                    hintStyle: TextStyle(fontSize: 13, color: context.textHint),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    fillColor: context.inputBg,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: context.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: context.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: context.primary, width: 1.5),
                    ),
                  ),
                  validator: validator,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateCard({required String title, required String subtitle, required TextEditingController controller, required VoidCallback onTap}) {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 12),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: context.inputBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.text.isEmpty ? 'dd/mm/yyyy' : controller.text,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: controller.text.isEmpty ? context.textHint : context.textPrimary),
                  ),
                  Icon(Icons.calendar_month_rounded, color: context.primary, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadioGroupCard({required String title, required String subtitle, required List<String> options, required String selected, required ValueChanged<String> onChanged}) {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 10),
          ...options.map((opt) {
            final isChosen = opt == selected;
            return InkWell(
              onTap: () => onChanged(opt),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: isChosen ? context.primary : context.border, width: 2),
                      ),
                      child: isChosen
                          ? Center(
                              child: Container(
                                width: 11,
                                height: 11,
                                decoration: BoxDecoration(shape: BoxShape.circle, color: context.primary),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        opt,
                        style: TextStyle(fontSize: 14, fontWeight: isChosen ? FontWeight.bold : FontWeight.w500, color: isChosen ? context.primary : context.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCheckboxGroupCard({required String title, required String subtitle, required List<String> options, required Set<String> selected, required ValueChanged<String> onToggle}) {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 10),
          ...options.map((opt) {
            final isChecked = selected.contains(opt);
            return InkWell(
              onTap: () => onToggle(opt),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: isChecked ? context.primary : Colors.transparent,
                        border: Border.all(color: isChecked ? context.primary : context.border, width: 2),
                      ),
                      child: isChecked ? const Center(child: Icon(Icons.check_rounded, size: 16, color: Colors.white)) : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        opt,
                        style: TextStyle(fontSize: 14, fontWeight: isChecked ? FontWeight.bold : FontWeight.w500, color: isChecked ? context.primary : context.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCategoryAndRoleCard() {
    final availableRoles = occupationCategories[_selectedWorkCategory] ?? [];

    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'મુખ્ય કાર્ય કેટેગરી (A થી J)',
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 4),
          Text('પહેલા મુખ્ય વિભાગ પસંદ કરો, પછી તેમાંથી તમારી ચોક્કસ કામગીરી પસંદ કરો:', style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
          const SizedBox(height: 12),

          // Category Dropdown
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: context.inputBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: context.border),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedWorkCategory,
                isExpanded: true,
                icon: Icon(Icons.arrow_drop_down_rounded, color: context.primary),
                items: occupationCategories.keys.map((cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Text(
                      cat,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                    ),
                  );
                }).toList(),
                onChanged: (newCat) {
                  if (newCat != null) {
                    setState(() {
                      _selectedWorkCategory = newCat;
                      final firstRole = occupationCategories[newCat]?.first ?? '';
                      _selectedWorkRole = firstRole;
                    });
                  }
                },
              ),
            ),
          ),

          const SizedBox(height: 16),
          Divider(color: context.border),
          const SizedBox(height: 12),

          Text(
            'કામગીરીનો પ્રકાર / Role in ' + _selectedWorkCategory + ' *',
            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 8),

          // Roles List
          ...availableRoles.map((role) {
            final isSelected = role == _selectedWorkRole;
            return InkWell(
              onTap: () {
                setState(() {
                  _selectedWorkRole = role;
                });
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: isSelected ? context.primary : context.border, width: 2),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(shape: BoxShape.circle, color: context.primary),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        role,
                        style: TextStyle(fontSize: 13.5, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? context.primary : context.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

          if (_selectedWorkRole.contains('અન્ય')) ...[
            const SizedBox(height: 10),
            TextFormField(
              controller: _workRoleOtherController,
              decoration: InputDecoration(
                hintText: 'અન્ય કામગીરીની વિગત લખો (Specify other role)',
                hintStyle: TextStyle(fontSize: 12.5, color: context.textHint),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                fillColor: context.inputBg,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: context.border),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSuvidhaCardUploadBox() {
    return _buildCardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'સુવિધા કાર્ડ અપલોડ *',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: context.successBg, borderRadius: BorderRadius.circular(6)),
                child: Text(
                  'MANDATORY',
                  style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: context.success, letterSpacing: 0.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Upload 1 supported file. Max 10 MB.', style: TextStyle(fontSize: 12, color: context.textSecondary)),
          const SizedBox(height: 16),

          // Upload action button
          OutlinedButton.icon(
            onPressed: _openUploadCardModal,
            icon: Icon(Icons.file_upload_outlined, color: context.primary, size: 20),
            label: Text(
              _selectedSuvidhaFileName == null ? 'Add file (ફાઇલ ઉમેરો)' : 'Change file (ફાઇલ બદલો)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.primary),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: context.primary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),

          if (_selectedSuvidhaFileName != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: context.inputBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: context.success.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: context.successBg, shape: BoxShape.circle),
                    child: Icon(Icons.check_circle_rounded, color: context.success, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedSuvidhaFileName!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
                        ),
                        Text('Card Number: ' + _suvidhaCardNumber + ' · 1.4 MB', style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close_rounded, size: 18, color: context.textSecondary),
                    onPressed: () {
                      setState(() {
                        _selectedSuvidhaFileName = null;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
