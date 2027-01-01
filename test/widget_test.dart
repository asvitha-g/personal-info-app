import 'package:flutter_test/flutter_test.dart';
import 'package:personal_info_app/main.dart';

void main() {
  testWidgets('Personal Info App loads successfully',
          (WidgetTester tester) async {
        await tester.pumpWidget(const PersonalInfoApp());

        expect(find.text('PERSONAL PROFILE'), findsOneWidget);
        expect(find.text('Asvitha N'), findsOneWidget);
      });
}