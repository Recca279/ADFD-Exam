import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tasc_travel_app/models/place.dart';
import 'package:tasc_travel_app/pages/home_page.dart';
import 'package:tasc_travel_app/services/place_service.dart';

class _FakePlaceService extends PlaceService {
  @override
  Future<List<Place>> getAllPlace() async {
    return const [
      Place(
        id: 1,
        name: 'Hoi An',
        location: 'Quang Nam, Vietnam',
        category: 'Hotels',
        imageUrl: '/images/hoi_an.jpg',
        rating: 4.0,
        description: 'Ancient town.',
        favorite: true,
      ),
      Place(
        id: 2,
        name: 'Sai Gon',
        location: 'Ho Chi Minh City, Vietnam',
        category: 'Flights',
        imageUrl: '/images/sai_gon.jpg',
        rating: 4.5,
        description: 'Southern hub.',
        favorite: true,
      ),
    ];
  }
}

void main() {
  testWidgets('HomePage loads and filters places from getAllPlace',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(placeService: _FakePlaceService()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Hoi');
    await tester.pump();

    expect(find.text('Hoi An'), findsOneWidget);
    expect(find.text('Sai Gon'), findsNothing);
  });
}
