import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snowtracker/app/snowtrack_app.dart';

void main() {
  testWidgets('shows an honest empty session state', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SnowTrackApp()));
    await tester.pumpAndSettle();

    expect(find.text('Prêt pour la montagne ?'), findsOneWidget);
    expect(find.text('Démarrer une session'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('0 km'), findsNothing);
  });
}
