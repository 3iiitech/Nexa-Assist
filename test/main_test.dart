import 'package:flutter_test/flutter_test.dart';
import 'package:nexa_assist/main.dart';

void main() {
  testWidgets('shows setup guidance when Supabase is not configured',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MyApp(isSupabaseConfigured: false),
    );

    expect(find.text('Nexa-Assist Todos'), findsOneWidget);
    expect(find.textContaining('Supabase is not configured'), findsOneWidget);
  });
}
