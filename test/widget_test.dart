import 'package:flutter_test/flutter_test.dart';
import 'package:aqua_smart/main.dart';
import 'package:aqua_smart/features/auth/login/login_screen.dart';

void main() {
  testWidgets('App should start on Login screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AquaSmartApp());

    // Verify that we are on the login screen.
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
