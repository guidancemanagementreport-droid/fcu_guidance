import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';
import '../models/report_model.dart';
import '../models/counseling_request_model.dart';
import '../models/notification_model.dart';
import '../models/resource_model.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  late final SupabaseClient _client;
  bool _initialized = false;

  Future<void> initialize({
    required String supabaseUrl,
    required String supabaseAnonKey,
  }) async {
    if (!_initialized) {
      await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
      _client = Supabase.instance.client;
      _initialized = true;
    }
  }

  SupabaseClient get client => _client;

  User? get currentUser => _client.auth.currentUser;
  String? get currentUserId => _client.auth.currentUser?.id;

  // ============================================
  // AUTHENTICATION
  // ============================================

  Future<AuthResponse> signInWithId({
    required String schoolId,
    required String password,
  }) async {
    // For ID-based login, we use email field with school_id@fcu.local format
    // This allows us to use Supabase Auth while maintaining ID-based login
    final email = '$schoolId@fcu.local';
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  // ============================================
  // USER MANAGEMENT
  // ============================================

  Future<UserModel?> getCurrentUserProfile() async {
    final userId = currentUserId;
    if (userId == null) return null;

    try {
      final response =
          await _client.from('users').select().eq('id', userId).single();

      return UserModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  Future<List<UserModel>> getAllUsers() async {
    try {
      final response = await _client
          .from('users')
          .select()
          .eq('is_archived', false)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<UserModel?> getUserById(String userId) async {
    try {
      final response =
          await _client.from('users').select().eq('id', userId).single();

      return UserModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  Future<UserModel> updateUserProfile({
    required String userId,
    String? fullName,
    String? gender,
    String? gradeLevel,
    String? department,
  }) async {
    final updates = <String, dynamic>{};
    if (fullName != null) updates['full_name'] = fullName;
    if (gender != null) updates['gender'] = gender;
    if (gradeLevel != null) updates['grade_level'] = gradeLevel;
    if (department != null) updates['department'] = department;

    final response =
        await _client
            .from('users')
            .update(updates)
            .eq('id', userId)
            .select()
            .single();

    return UserModel.fromJson(response);
  }

  Future<void> archiveUser(String userId) async {
    await _client
        .from('users')
        .update({'is_archived': true, 'is_active': false})
        .eq('id', userId);
  }

  Future<void> activateUser(String userId) async {
    await _client
        .from('users')
        .update({'is_active': true, 'is_archived': false})
        .eq('id', userId);
  }

  // ============================================
  // REPORTS
  // ============================================

  Future<ReportModel> createReport({
    required String studentId,
    required String title,
    required String details,
    bool isAnonymous = false,
  }) async {
    final response =
        await _client
            .from('reports')
            .insert({
              'student_id': studentId,
              'title': title,
              'details': details,
              'is_anonymous': isAnonymous,
              'status': 'submitted',
            })
            .select()
            .single();

    return ReportModel.fromJson(response);
  }

  Future<List<ReportModel>> getStudentReports(String studentId) async {
    try {
      final response = await _client
          .from('reports')
          .select()
          .eq('student_id', studentId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ReportModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<ReportModel>> getTeacherReports(String teacherId) async {
    try {
      final response = await _client
          .from('reports')
          .select()
          .or('teacher_id.eq.$teacherId,teacher_id.is.null')
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ReportModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<ReportModel>> getCounselorReports(String counselorId) async {
    try {
      final response = await _client
          .from('reports')
          .select()
          .or('counselor_id.eq.$counselorId,counselor_id.is.null')
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ReportModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<ReportModel> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? teacherId,
    String? counselorId,
  }) async {
    final updates = <String, dynamic>{'status': status.toString()};
    if (teacherId != null) updates['teacher_id'] = teacherId;
    if (counselorId != null) updates['counselor_id'] = counselorId;

    final response =
        await _client
            .from('reports')
            .update(updates)
            .eq('id', reportId)
            .select()
            .single();

    return ReportModel.fromJson(response);
  }

  // ============================================
  // COUNSELING REQUESTS
  // ============================================

  Future<CounselingRequestModel> createCounselingRequest({
    required String studentId,
    String? reportId,
    String? requestDetails,
  }) async {
    final response =
        await _client
            .from('counseling_requests')
            .insert({
              'student_id': studentId,
              'report_id': reportId,
              'request_details': requestDetails,
              'status': 'requested',
            })
            .select()
            .single();

    return CounselingRequestModel.fromJson(response);
  }

  Future<List<CounselingRequestModel>> getStudentCounselingRequests(
    String studentId,
  ) async {
    try {
      final response = await _client
          .from('counseling_requests')
          .select()
          .eq('student_id', studentId)
          .order('created_at', ascending: false);

      return (response as List)
          .map(
            (json) =>
                CounselingRequestModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<CounselingRequestModel>> getCounselorRequests(
    String counselorId,
  ) async {
    try {
      final response = await _client
          .from('counseling_requests')
          .select()
          .eq('counselor_id', counselorId)
          .order('created_at', ascending: false);

      return (response as List)
          .map(
            (json) =>
                CounselingRequestModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<CounselingRequestModel> updateCounselingRequest({
    required String requestId,
    required CounselingStatus status,
    String? counselorId,
  }) async {
    final updates = <String, dynamic>{'status': status.toString()};
    if (counselorId != null) updates['counselor_id'] = counselorId;

    final response =
        await _client
            .from('counseling_requests')
            .update(updates)
            .eq('id', requestId)
            .select()
            .single();

    return CounselingRequestModel.fromJson(response);
  }

  // ============================================
  // NOTIFICATIONS
  // ============================================

  Future<List<NotificationModel>> getUserNotifications(String userId) async {
    try {
      final response = await _client
          .from('notifications')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List)
          .map(
            (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    await _client
        .from('notifications')
        .update({'is_read': true})
        .eq('id', notificationId);
  }

  Future<void> createNotification({
    required String userId,
    required String title,
    required String message,
    NotificationType type = NotificationType.info,
    String? relatedId,
  }) async {
    await _client.from('notifications').insert({
      'user_id': userId,
      'title': title,
      'message': message,
      'type': type.toString(),
      'related_id': relatedId,
    });
  }

  // ============================================
  // RESOURCE LIBRARY
  // ============================================

  Future<List<ResourceModel>> getResources({bool publicOnly = true}) async {
    try {
      var query = _client.from('resource_library').select();
      if (publicOnly) {
        query = query.eq('is_public', true);
      }
      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map((json) => ResourceModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<ResourceModel> createResource({
    required String counselorId,
    required String title,
    required String fileUrl,
    required ResourceFileType fileType,
    String? description,
    String? category,
    bool isPublic = true,
  }) async {
    final response =
        await _client
            .from('resource_library')
            .insert({
              'counselor_id': counselorId,
              'title': title,
              'file_url': fileUrl,
              'file_type': fileType.toString(),
              'description': description,
              'category': category,
              'is_public': isPublic,
            })
            .select()
            .single();

    return ResourceModel.fromJson(response);
  }

  // ============================================
  // FILE UPLOAD
  // ============================================

  Future<String> uploadFile({
    required String bucket,
    required String path,
    required Uint8List fileBytes,
    String? contentType,
  }) async {
    await _client.storage
        .from(bucket)
        .uploadBinary(
          path,
          fileBytes,
          fileOptions: FileOptions(
            contentType: contentType ?? 'application/octet-stream',
            upsert: true,
          ),
        );

    final url = _client.storage.from(bucket).getPublicUrl(path);
    return url;
  }

  // ============================================
  // ANALYTICS
  // ============================================

  Future<Map<String, dynamic>> getAnalytics() async {
    try {
      final reports = await _client.from('reports').select('status');
      final counseling = await _client
          .from('counseling_requests')
          .select('status');

      final reportsList = reports as List? ?? [];
      final counselingList = counseling as List? ?? [];

      int totalReports = reportsList.length;
      int openCases =
          reportsList.where((r) => (r as Map)['status'] != 'settled').length;
      int resolvedCases =
          reportsList.where((r) => (r as Map)['status'] == 'settled').length;
      int activeCounseling =
          counselingList
              .where(
                (c) => c['status'] != 'completed' && c['status'] != 'cancelled',
              )
              .length;

      return {
        'total_reports': totalReports,
        'open_cases': openCases,
        'resolved_cases': resolvedCases,
        'active_counseling_requests': activeCounseling,
      };
    } catch (e) {
      return {
        'total_reports': 0,
        'open_cases': 0,
        'resolved_cases': 0,
        'active_counseling_requests': 0,
      };
    }
  }
}
