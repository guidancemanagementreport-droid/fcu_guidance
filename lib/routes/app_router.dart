import 'package:go_router/go_router.dart';
import '../pages/home_page.dart';
import '../pages/login_page.dart';
import '../pages/student/student_dashboard.dart';
import '../pages/teacher/teacher_dashboard.dart';
import '../pages/counselor/counselor_dashboard.dart';
import '../pages/admin/admin_dashboard.dart';
import '../providers/auth_provider.dart';
import '../models/user_model.dart';
import 'package:provider/provider.dart';

class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: '/',
      redirect: (context, state) {
        final authProvider = Provider.of<AuthProvider>(context, listen: false);
        final isAuthenticated = authProvider.isAuthenticated;
        final currentUser = authProvider.currentUser;

        // If not authenticated and trying to access protected route
        if (!isAuthenticated &&
            state.matchedLocation != '/login' &&
            state.matchedLocation != '/') {
          return '/login';
        }

        // If authenticated, redirect based on role
        if (isAuthenticated && currentUser != null) {
          final role = currentUser.role;

          // Redirect to appropriate dashboard if accessing root
          if (state.matchedLocation == '/' ||
              state.matchedLocation == '/login') {
            switch (role) {
              case UserRole.student:
                return '/student/dashboard';
              case UserRole.teacher:
                return '/teacher/dashboard';
              case UserRole.counselor:
                return '/counselor/dashboard';
              case UserRole.admin:
                return '/admin/dashboard';
            }
          }

          // Role-based route protection
          if (state.matchedLocation.startsWith('/student') &&
              role != UserRole.student) {
            return '/${role.toString()}/dashboard';
          }
          if (state.matchedLocation.startsWith('/teacher') &&
              role != UserRole.teacher) {
            return '/${role.toString()}/dashboard';
          }
          if (state.matchedLocation.startsWith('/counselor') &&
              role != UserRole.counselor) {
            return '/${role.toString()}/dashboard';
          }
          if (state.matchedLocation.startsWith('/admin') &&
              role != UserRole.admin) {
            return '/${role.toString()}/dashboard';
          }
        }

        return null; // No redirect needed
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomePage()),
        GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
        // Student routes
        GoRoute(
          path: '/student/dashboard',
          builder: (context, state) => const StudentDashboard(),
        ),
        // Teacher routes
        GoRoute(
          path: '/teacher/dashboard',
          builder: (context, state) => const TeacherDashboard(),
        ),
        // Counselor routes
        GoRoute(
          path: '/counselor/dashboard',
          builder: (context, state) => const CounselorDashboard(),
        ),
        // Admin routes
        GoRoute(
          path: '/admin/dashboard',
          builder: (context, state) => const AdminDashboard(),
        ),
      ],
    );
  }
}
