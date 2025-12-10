class ReportModel {
  final String id;
  final String studentId;
  final String? teacherId;
  final String? counselorId;
  final String title;
  final String details;
  final ReportStatus status;
  final bool isAnonymous;
  final DateTime createdAt;
  final DateTime updatedAt;

  ReportModel({
    required this.id,
    required this.studentId,
    this.teacherId,
    this.counselorId,
    required this.title,
    required this.details,
    this.status = ReportStatus.submitted,
    this.isAnonymous = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      id: json['id'] as String,
      studentId: json['student_id'] as String,
      teacherId: json['teacher_id'] as String?,
      counselorId: json['counselor_id'] as String?,
      title: json['title'] as String,
      details: json['details'] as String,
      status: ReportStatus.fromString(json['status'] as String),
      isAnonymous: json['is_anonymous'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'teacher_id': teacherId,
      'counselor_id': counselorId,
      'title': title,
      'details': details,
      'status': status.toString(),
      'is_anonymous': isAnonymous,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ReportModel copyWith({
    String? id,
    String? studentId,
    String? teacherId,
    String? counselorId,
    String? title,
    String? details,
    ReportStatus? status,
    bool? isAnonymous,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ReportModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      teacherId: teacherId ?? this.teacherId,
      counselorId: counselorId ?? this.counselorId,
      title: title ?? this.title,
      details: details ?? this.details,
      status: status ?? this.status,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum ReportStatus {
  submitted,
  teacherReviewed,
  forwarded,
  counselorConfirmed,
  settled;

  static ReportStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return ReportStatus.submitted;
      case 'teacher_reviewed':
        return ReportStatus.teacherReviewed;
      case 'forwarded':
        return ReportStatus.forwarded;
      case 'counselor_confirmed':
        return ReportStatus.counselorConfirmed;
      case 'settled':
        return ReportStatus.settled;
      default:
        throw ArgumentError('Invalid status: $status');
    }
  }

  @override
  String toString() {
    switch (this) {
      case ReportStatus.submitted:
        return 'submitted';
      case ReportStatus.teacherReviewed:
        return 'teacher_reviewed';
      case ReportStatus.forwarded:
        return 'forwarded';
      case ReportStatus.counselorConfirmed:
        return 'counselor_confirmed';
      case ReportStatus.settled:
        return 'settled';
    }
  }

  String get displayName {
    switch (this) {
      case ReportStatus.submitted:
        return 'Submitted';
      case ReportStatus.teacherReviewed:
        return 'Teacher Reviewed';
      case ReportStatus.forwarded:
        return 'Forwarded';
      case ReportStatus.counselorConfirmed:
        return 'Counselor Confirmed';
      case ReportStatus.settled:
        return 'Settled';
    }
  }
}
