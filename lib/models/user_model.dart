class UserModel {
  final String id;
  final String schoolId;
  final UserRole role;
  final String fullName;
  final String? gender;
  final String? gradeLevel; // For students
  final String? department; // For teachers/counselors
  final bool isActive;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.schoolId,
    required this.role,
    required this.fullName,
    this.gender,
    this.gradeLevel,
    this.department,
    this.isActive = true,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      schoolId: json['school_id'] as String,
      role: UserRole.fromString(json['role'] as String),
      fullName: json['full_name'] as String,
      gender: json['gender'] as String?,
      gradeLevel: json['grade_level'] as String?,
      department: json['department'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      isArchived: json['is_archived'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'school_id': schoolId,
      'role': role.toString(),
      'full_name': fullName,
      'gender': gender,
      'grade_level': gradeLevel,
      'department': department,
      'is_active': isActive,
      'is_archived': isArchived,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? schoolId,
    UserRole? role,
    String? fullName,
    String? gender,
    String? gradeLevel,
    String? department,
    bool? isActive,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      schoolId: schoolId ?? this.schoolId,
      role: role ?? this.role,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      gradeLevel: gradeLevel ?? this.gradeLevel,
      department: department ?? this.department,
      isActive: isActive ?? this.isActive,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum UserRole {
  student,
  teacher,
  counselor,
  admin;

  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'student':
        return UserRole.student;
      case 'teacher':
        return UserRole.teacher;
      case 'counselor':
        return UserRole.counselor;
      case 'admin':
        return UserRole.admin;
      default:
        throw ArgumentError('Invalid role: $role');
    }
  }

  @override
  String toString() {
    switch (this) {
      case UserRole.student:
        return 'student';
      case UserRole.teacher:
        return 'teacher';
      case UserRole.counselor:
        return 'counselor';
      case UserRole.admin:
        return 'admin';
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.counselor:
        return 'Counselor';
      case UserRole.admin:
        return 'System Admin';
    }
  }
}
