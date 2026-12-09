import 'package:fit_flow/features/auth/presentation/login/login_view.dart';
import 'package:fit_flow/features/onboarding/presentation/goal_selection/goal_selection_view.dart';
import 'package:fit_flow/shared/widgets/radio_option_card.dart';
import 'package:fit_flow/shared/widgets/segmented_selector_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

bool _isCardSelected(WidgetTester tester, String title) => tester
    .widget<RadioOptionCard>(
      find.ancestor(
        of: find.text(title),
        matching: find.byType(RadioOptionCard),
      ),
    )
    .selected;

bool _isSegmentSelected(WidgetTester tester, String label) => tester
    .widget<SegmentedSelectorItem>(
      find.ancestor(
        of: find.text(label),
        matching: find.byType(SegmentedSelectorItem),
      ),
    )
    .selected;

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('Continue as Guest opens goal selection', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginView()));

    await tester.ensureVisible(find.text('Continue as Guest'));
    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsNothing);
    expect(find.text('Select Your Goal'), findsOneWidget);
  });

  testWidgets('Defaults match the design', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GoalSelectionView()));

    expect(_isCardSelected(tester, 'Get Strong'), isTrue);
    expect(_isCardSelected(tester, 'Build Muscle'), isFalse);
    expect(_isSegmentSelected(tester, '3 Days'), isTrue);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('Tapping a goal and a day count selects them', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GoalSelectionView()));

    await tester.tap(find.text('Build Muscle'));
    await tester.ensureVisible(find.text('5+ Days'));
    await tester.tap(find.text('5+ Days'));
    await tester.pumpAndSettle();

    expect(_isCardSelected(tester, 'Build Muscle'), isTrue);
    expect(_isCardSelected(tester, 'Get Strong'), isFalse);
    expect(_isSegmentSelected(tester, '5+ Days'), isTrue);
    expect(_isSegmentSelected(tester, '3 Days'), isFalse);
  });
}
