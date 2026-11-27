import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

/// Manages user authentication, profile data persistence, applied jobs,
/// and saved items across app sessions.
class SessionManager {
  SessionManager._();

  static const String _fileName = 'sklps_user_session.json';
  static bool _isLoggedIn = false;
  static bool _hasRegistered = false;

  // Active User Profile State (defaults match high-fidelity profile designs)
  static Map<String, dynamic> _profile = {
    'name': 'Vikram Desai',
    'mobile': '+91 98765 43210',
    'email': 'vikram@mail.com',
    'dob': '14 Aug 1990',
    'gender': 'Male',
    'bloodGroup': 'B+',
    'maritalStatus': 'Married',
    'occupation': 'Businessman',
    'address': '12, Lake View, Adajan, Surat, Gujarat',
    'city': 'Surat',
    'state': 'Gujarat',
    'country': 'India',
    'pincode': '395009',
    'village': 'Madhapar, Kutch',
    'gotra': 'Kashyap',
    'education': 'B.Com / MBA',
    'memberId': 'SMJ-20481',
    'suvidhaCardNumber': 'SV-2025-4921',
    'suvidhaCardUrl':
        'https://images.unsplash.com/photo-1589330694653-dad6ef0140be?auto=format&fit=crop&w=800&q=80',
    'registeredOn': '12 Jan 2025',
    'status': 'Verified',
    'avatarUrl':
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
    'appliedJobIds': <String>['1'],
    'savedJobIds': <String>['2'],
    'savedBusinessIds': <String>['1'],
  };

  /// Reactive notifiers for instant UI updates across screens
  static final ValueNotifier<String> userNameNotifier =
      ValueNotifier<String>(_profile['name'] as String);

  static final ValueNotifier<Map<String, dynamic>> profileNotifier =
      ValueNotifier<Map<String, dynamic>>(Map.from(_profile));

  /// User collections notifiers
  static final ValueNotifier<Set<String>> appliedJobsNotifier =
      ValueNotifier<Set<String>>(Set.from(_profile['appliedJobIds'] as List));

  static final ValueNotifier<Set<String>> savedJobsNotifier =
      ValueNotifier<Set<String>>(Set.from(_profile['savedJobIds'] as List));

  static final ValueNotifier<Set<String>> savedBusinessesNotifier =
      ValueNotifier<Set<String>>(Set.from(_profile['savedBusinessIds'] as List));

  // Getters
  static bool get isLoggedIn => _isLoggedIn;
  static bool get hasRegistered => _hasRegistered;
  static String? get userMobile => _profile['mobile'] as String?;
  static String get userName => _profile['name'] as String;
  static String? get suvidhaCardUrl => _profile['suvidhaCardUrl'] as String?;
  static String get suvidhaCardNumber =>
      (_profile['suvidhaCardNumber'] as String?) ?? 'SV-2025-4921';
  static Map<String, dynamic> get profile => Map.unmodifiable(_profile);
  static Set<String> get appliedJobIds => Set.unmodifiable(appliedJobsNotifier.value);
  static Set<String> get savedJobIds => Set.unmodifiable(savedJobsNotifier.value);
  static Set<String> get savedBusinessIds => Set.unmodifiable(savedBusinessesNotifier.value);

  /// Helper to locate a safe writable file on the device
  static Future<File?> _getSessionFile() async {
    if (kIsWeb) return null;
    try {
      final tempDir = Directory.systemTemp;
      Directory targetDir = tempDir;

      // On Android and iOS, locate persistent documents/app_flutter directory
      try {
        final parent = tempDir.parent;
        if (await parent.exists()) {
          for (final dirName in [
            'app_flutter',
            'files',
            'Documents',
            'Library/Application Support',
          ]) {
            final candidate = Directory('${parent.path}/$dirName');
            if (await candidate.exists()) {
              targetDir = candidate;
              break;
            }
          }
        }
      } catch (_) {}

      return File('${targetDir.path}/$_fileName');
    } catch (e) {
      debugPrint('SessionManager: Error getting session file path: $e');
      return null;
    }
  }

  /// Load session on app startup
  static Future<bool> loadSession() async {
    try {
      final file = await _getSessionFile();
      if (file != null && await file.exists()) {
        final content = await file.readAsString();
        if (content.trim().isNotEmpty) {
          final data = jsonDecode(content) as Map<String, dynamic>;
          _isLoggedIn = data['isLoggedIn'] as bool? ?? false;
          _hasRegistered = data['hasRegistered'] as bool? ?? _isLoggedIn;

          data.forEach((key, value) {
            if (key == 'appliedJobIds' || key == 'savedJobIds' || key == 'savedBusinessIds') {
              if (value is List) {
                _profile[key] = List<String>.from(value);
              }
            } else if (value != null && value.toString().trim().isNotEmpty) {
              _profile[key] = value;
            }
          });

          _syncNotifiers();
          debugPrint('SessionManager: Loaded session for user: ${_profile['name']}');
          return _isLoggedIn;
        }
      }
    } catch (e) {
      debugPrint('SessionManager: Error loading session: $e');
    }
    _isLoggedIn = false;
    return false;
  }

  /// Sync all notifiers after mutation
  static void _syncNotifiers() {
    userNameNotifier.value = _profile['name'] as String;
    profileNotifier.value = Map.from(_profile);
    appliedJobsNotifier.value = Set<String>.from(_profile['appliedJobIds'] as List);
    savedJobsNotifier.value = Set<String>.from(_profile['savedJobIds'] as List);
    savedBusinessesNotifier.value = Set<String>.from(_profile['savedBusinessIds'] as List);
  }

  /// Save persistent session to disk
  static Future<void> _persist() async {
    try {
      final file = await _getSessionFile();
      if (file != null) {
        final payload = {
          'isLoggedIn': _isLoggedIn,
          'hasRegistered': _hasRegistered,
          ..._profile,
          'savedAt': DateTime.now().toIso8601String(),
        };
        await file.writeAsString(jsonEncode(payload), flush: true);
      }
    } catch (e) {
      debugPrint('SessionManager: Error writing session: $e');
    }
  }

  /// Save session on simple mobile login
  static Future<void> saveLogin({
    required String mobile,
    String name = 'Rohan Patel',
  }) async {
    _isLoggedIn = true;
    _hasRegistered = true;
    _profile['mobile'] = mobile;
    if (name.trim().isNotEmpty) {
      _profile['name'] = name.trim();
    }
    _syncNotifiers();
    await _persist();
  }

  /// Save complete registration payload from RegistrationFormScreen
  static Future<void> saveFullProfile(Map<String, dynamic> registrationData) async {
    _isLoggedIn = true;
    _hasRegistered = true;
    registrationData.forEach((key, value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        _profile[key] = value;
      }
    });
    // Ensure memberId and registeredOn are set
    if (_profile['memberId'] == null || (_profile['memberId'] as String).isEmpty) {
      final randomNum = DateTime.now().millisecondsSinceEpoch % 90000 + 10000;
      _profile['memberId'] = 'SMJ-$randomNum';
    }
    if (_profile['registeredOn'] == null || (_profile['registeredOn'] as String).isEmpty) {
      _profile['registeredOn'] = 'Today';
    }
    _profile['status'] = 'Verified';

    _syncNotifiers();
    await _persist();
  }

  /// Update user profile (e.g. from EditProfileScreen)
  static Future<void> updateProfile(Map<String, String> updatedData) async {
    updatedData.forEach((key, value) {
      if (value.trim().isNotEmpty) {
        _profile[key] = value.trim();
      }
    });
    _syncNotifiers();
    await _persist();
  }

  /// Update user name only
  static Future<void> updateUserName(String newName) async {
    if (newName.trim().isNotEmpty) {
      _profile['name'] = newName.trim();
      _syncNotifiers();
      await _persist();
    }
  }

  /// Apply to a Job
  static Future<void> applyToJob(String jobId) async {
    final list = List<String>.from(_profile['appliedJobIds'] as List);
    if (!list.contains(jobId)) {
      list.add(jobId);
      _profile['appliedJobIds'] = list;
      _syncNotifiers();
      await _persist();
    }
  }

  static bool isJobApplied(String jobId) {
    return (_profile['appliedJobIds'] as List).contains(jobId);
  }

  /// Toggle Bookmark on a Job
  static Future<bool> toggleSavedJob(String jobId) async {
    final list = List<String>.from(_profile['savedJobIds'] as List);
    bool isNowSaved;
    if (list.contains(jobId)) {
      list.remove(jobId);
      isNowSaved = false;
    } else {
      list.add(jobId);
      isNowSaved = true;
    }
    _profile['savedJobIds'] = list;
    _syncNotifiers();
    await _persist();
    return isNowSaved;
  }

  static bool isJobSaved(String jobId) {
    return (_profile['savedJobIds'] as List).contains(jobId);
  }

  /// Toggle Bookmark on a Business
  static Future<bool> toggleSavedBusiness(String businessId) async {
    final list = List<String>.from(_profile['savedBusinessIds'] as List);
    bool isNowSaved;
    if (list.contains(businessId)) {
      list.remove(businessId);
      isNowSaved = false;
    } else {
      list.add(businessId);
      isNowSaved = true;
    }
    _profile['savedBusinessIds'] = list;
    _syncNotifiers();
    await _persist();
    return isNowSaved;
  }

  static bool isBusinessSaved(String businessId) {
    return (_profile['savedBusinessIds'] as List).contains(businessId);
  }

  /// Logout and persist logged-out state (maintaining registered user status)
  static Future<void> logout() async {
    _isLoggedIn = false;
    _hasRegistered = true;
    _profile['name'] = 'Vikram Desai';
    _profile['mobile'] = '+91 98765 43210';
    _profile['appliedJobIds'] = <String>[];
    _profile['savedJobIds'] = <String>[];
    _profile['savedBusinessIds'] = <String>[];
    _syncNotifiers();
    await _persist();
    debugPrint('SessionManager: Logged out successfully. User remains registered.');
  }
}
