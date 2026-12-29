import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_tambahan/main.dart';

void main() {
  testWidgets('GaleriApp renders HomePage title', (WidgetTester tester) async {
    await tester.pumpWidget(const GaleriApp());
    expect(find.text('Galeri Foto'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
