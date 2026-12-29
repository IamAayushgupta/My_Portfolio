import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_flutter/main.dart';

void main() {
  testWidgets('Portfolio renders hero name', (WidgetTester tester) async {
    await tester.pumpWidget(const MyPortfolioApp());
    await tester.pump();

    expect(find.text('Aayush Gupta'), findsWidgets);
    expect(find.text('Explore Selected Works'), findsOneWidget);
  });
}
