enum BookingStatus { upcoming, ongoing, completed, cancelled }

/// A demonstration booking row used by history and dashboard previews.
class DemoBooking {
  const DemoBooking({
    required this.id,
    required this.pickupKey,
    required this.dropKey,
    required this.carNameKey,
    required this.dateLabel,
    required this.status,
  });

  final String id;
  final String pickupKey;
  final String dropKey;
  final String carNameKey;
  final String dateLabel;
  final BookingStatus status;

  String get statusKey => switch (status) {
        BookingStatus.upcoming => 'dash.upcoming',
        BookingStatus.ongoing => 'dash.ongoing',
        BookingStatus.completed => 'dash.completed',
        BookingStatus.cancelled => 'dash.cancelled',
      };
}
