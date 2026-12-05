/// A demonstration vehicle record.
///
/// Phase 1 has no inventory backend. Every instance created by
/// `DemoData.cars` is presentation data only and is labelled as such in the UI.
class Car {
  const Car({
    required this.id,
    required this.nameKey,
    required this.categoryId,
    required this.seats,
    required this.fuelKey,
    required this.transmissionKey,
    required this.ac,
    required this.demoPricePerDay,
  });

  final String id;
  final String nameKey;
  final String categoryId;
  final int seats;

  /// One of: petrol, diesel, electric, cng.
  final String fuelKey;

  /// One of: manual, automatic.
  final String transmissionKey;

  final bool ac;

  /// Demonstration-only price. Never presented as a live quote.
  final int demoPricePerDay;

  String get fuelLabelKey => 'home.featured.$fuelKey';

  String get transmissionLabelKey => 'home.featured.$transmissionKey';
}
