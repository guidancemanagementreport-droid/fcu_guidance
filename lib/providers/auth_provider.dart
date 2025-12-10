import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/supabase_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final SupabaseService _supabase = SupabaseService();

  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  AuthProvider() {
    _init();
  }

  Future<void> _init() async {
    _supabase.authStateChanges.listen((authState) async {
      final event = authState.event;
      if (event.toString().contains('signedIn') ||
          event.toString().contains('userUpdated')) {
        await loadCurrentUser();
      } else if (event.toString().contains('signedOut') ||
          event.toString().contains('userDeleted')) {
        _currentUser = null;
        notifyListeners();
      }
    });

    // Load current user if already signed in
    if (_supabase.currentUser != null) {
      await loadCurrentUser();
    }
  }

  Future<bool> signIn({
    required String schoolId,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _authService.signIn(
        schoolId: schoolId,
        password: password,
      );

      if (user != null) {
        _currentUser = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Sign in error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    await _authService.signOut();
    _currentUser = null;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadCurrentUser() async {
    try {
      _currentUser = await _authService.getCurrentUser();
      notifyListeners();
    } catch (e) {
      debugPrint('Load current user error: $e');
      _currentUser = null;
      notifyListeners();
    }
  }

  Future<void> refreshUser() async {
    await loadCurrentUser();
  }
}
