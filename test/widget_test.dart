import 'package:fit_flow/features/splash/presentation/splash/splash_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Splash screen shows branding', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SplashView()));

    expect(find.text('FitFlow'), findsOneWidget);
    expect(find.text('ELEVATE YOUR MOVEMENT'), findsOneWidget);
    expect(find.text('POWERED BY'), findsOneWidget);
    expect(find.text('Google'), findsOneWidget);
  });
}
