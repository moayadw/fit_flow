import 'package:material_ui/material_ui.dart';

/// Holds the login form's input and validation errors.
class LoginController extends ChangeNotifier {
  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  String _email = '';
  String _password = '';

  String? _emailError;
  String? get emailError => _emailError;

  String? _passwordError;
  String? get passwordError => _passwordError;

  void updateEmail(String value) {
    _email = value.trim();
    if (_emailError != null) {
      _emailError = null;
      notifyListeners();
    }
  }

  void updatePassword(String value) {
    _password = value;
    if (_passwordError != null) {
      _passwordError = null;
      notifyListeners();
    }
  }

  /// Validates the form. Returns true when the input is valid.
  bool signIn() {
    _emailError = _email.isEmpty
        ? 'Enter your email address'
        : _emailPattern.hasMatch(_email)
        ? null
        : 'Enter a valid email address';
    _passwordError = _password.isEmpty ? 'Enter your password' : null;
    notifyListeners();

    // TODO(auth): call the auth service once one exists.
    return _emailError == null && _passwordError == null;
  }
}
