class CounselingRequestModel {
  final String id;
  final String studentId;
  final String? counselorId;
  final String? reportId;
  final CounselingStatus status;
  final String? requestDetails;
  final DateTime createdAt;
  final DateTime updatedAt;

  CounselingRequestModel({
    required this.id,
    required this.studentId,
    this.counselorId,
    this.reportId,
    this.status = CounselingStatus.requested,
    this.requestDetails,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CounselingRequestModel.fromJson(Map<String, dynamic> json) {
    return CounselingRequestModel(
      id: json['id'] as String,
      studentId: json['student_id'] as String,
      counselorId: json['counselor_id'] as String?,
      reportId: json['report_id'] as String?,
      status: CounselingStatus.fromString(json['status'] as String),
      requestDetails: json['request_details'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'counselor_id': counselorId,
      'report_id': reportId,
      'status': status.toString(),
      'request_details': requestDetails,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

enum CounselingStatus {
  requested,
  approved,
  completed,
  cancelled;

  static CounselingStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'requested':
        return CounselingStatus.requested;
      case 'approved':
        return CounselingStatus.approved;
      case 'completed':
        return CounselingStatus.completed;
      case 'cancelled':
        return CounselingStatus.cancelled;
      default:
        throw ArgumentError('Invalid status: $status');
    }
  }

  @override
  String toString() {
    switch (this) {
      case CounselingStatus.requested:
        return 'requested';
      case CounselingStatus.approved:
        return 'approved';
      case CounselingStatus.completed:
        return 'completed';
      case CounselingStatus.cancelled:
        return 'cancelled';
    }
  }

  String get displayName {
    switch (this) {
      case CounselingStatus.requested:
        return 'Requested';
      case CounselingStatus.approved:
        return 'Approved';
      case CounselingStatus.completed:
        return 'Completed';
      case CounselingStatus.cancelled:
        return 'Cancelled';
    }
  }
}
