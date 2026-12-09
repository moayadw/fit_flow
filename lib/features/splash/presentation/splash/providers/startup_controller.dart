import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Keeps the splash screen up for [splashDuration], then marks the app ready.
class StartupController extends ChangeNotifier {
  StartupController({this.splashDuration = const Duration(seconds: 2)}) {
    _timer = Timer(splashDuration, _markReady);
  }

  final Duration splashDuration;
  late final Timer _timer;

  bool _isReady = false;
  bool get isReady => _isReady;

  void _markReady() {
    _isReady = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
