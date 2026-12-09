import 'package:fit_flow/app/startup_gate.dart';
import 'package:fit_flow/features/auth/presentation/login/login_view.dart';
import 'package:fit_flow/features/splash/presentation/splash/providers/startup_controller.dart';
import 'package:fit_flow/features/splash/presentation/splash/splash_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Login screen shows the form', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginView()));

    expect(find.text('FitFlow Pure'), findsOneWidget);
    expect(find.text('EMAIL ADDRESS'), findsOneWidget);
    expect(find.text('PASSWORD'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Google'), findsOneWidget);
    expect(find.text('Apple'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Sign In with empty fields shows errors', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginView()));

    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets('Invalid email shows an error; typing clears it', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginView()));

    await tester.enterText(find.byType(TextField).first, 'not-an-email');
    await tester.tap(find.text('Sign In'));
    await tester.pump();
    expect(find.text('Enter a valid email address'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'me@example.com');
    await tester.pump();
    expect(find.text('Enter a valid email address'), findsNothing);
  });

  testWidgets('Splash is followed by the login screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<StartupController>(
          create: (_) => StartupController(),
          child: const StartupGate(),
        ),
      ),
    );

    expect(find.byType(SplashView), findsOneWidget);
    expect(find.byType(LoginView), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(SplashView), findsNothing);
    expect(find.byType(LoginView), findsOneWidget);
  });
}
