import 'package:flutter/foundation.dart';

import '../enums/user_role.dart';

final LocalSessionStore sessionStore = LocalSessionStore();

class LocalSessionStore extends ChangeNotifier {
  bool _isSignedIn = false;
  String _displayName = '';
  String _email = '';
  UserRole? _activeRole;

  bool get isSignedIn => _isSignedIn;
  String get displayName => _displayName;
  String get email => _email;
  UserRole? get activeRole => _activeRole;
  bool get hasActiveRole => _activeRole != null;

  String get initials {
    final source = _displayName.trim();
    if (source.isEmpty) {
      return 'TB';
    }

    final parts = source.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void startMockSession({required String displayName, required String email}) {
    _isSignedIn = true;
    _displayName = displayName.trim();
    _email = email.trim();
    _activeRole = null;
    notifyListeners();
  }

  void setActiveRole(UserRole role) {
    if (!_isSignedIn) {
      return;
    }

    if (_activeRole == role) {
      return;
    }

    _activeRole = role;
    notifyListeners();
  }

  void clearSession() {
    _isSignedIn = false;
    _displayName = '';
    _email = '';
    _activeRole = null;
    notifyListeners();
  }

  String routeForRole(UserRole role) {
    switch (role) {
      case UserRole.user:
        return '/user-home';
      case UserRole.owner:
        return '/owner-dashboard';
    }
  }
}
