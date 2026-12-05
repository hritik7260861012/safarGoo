import 'package:material_ui/material_ui.dart';

import '../../models/booking_summary.dart';
import '../../models/car.dart';
import '../../models/car_category.dart';
import '../../models/destination.dart';
import '../../models/notification_item.dart';

/// DEMONSTRATION PRESENTATION DATA — NOT PRODUCTION INVENTORY.
///
/// Phase 1 intentionally ships without Firebase, inventory, pricing or
/// booking services. Everything below exists to exercise the UI and is always
/// surfaced with a "demo" or "UI preview" label.
abstract final class DemoData {
  static const List<CarCategory> categories = <CarCategory>[
    CarCategory(
      id: 'hatchback',
      nameKey: 'home.categories.hatchback',
      icon: Icons.directions_car_outlined,
    ),
    CarCategory(
      id: 'sedan',
      nameKey: 'home.categories.sedan',
      icon: Icons.local_taxi_outlined,
    ),
    CarCategory(
      id: 'suv',
      nameKey: 'home.categories.suv',
      icon: Icons.directions_car_filled_outlined,
    ),
    CarCategory(
      id: 'muv',
      nameKey: 'home.categories.muv',
      icon: Icons.airport_shuttle_outlined,
    ),
    CarCategory(
      id: 'luxury',
      nameKey: 'home.categories.luxury',
      icon: Icons.workspace_premium_outlined,
    ),
    CarCategory(
      id: 'premium',
      nameKey: 'home.categories.premium',
      icon: Icons.star_outline_rounded,
    ),
    CarCategory(
      id: 'other',
      nameKey: 'home.categories.other',
      icon: Icons.more_horiz_rounded,
    ),
  ];

  static const List<Car> cars = <Car>[
    Car(
      id: 'urban-hatchback',
      nameKey: 'demo.car.urbanHatchback',
      categoryId: 'hatchback',
      seats: 5,
      fuelKey: 'petrol',
      transmissionKey: 'manual',
      ac: true,
      demoPricePerDay: 3200,
    ),
    Car(
      id: 'city-sedan',
      nameKey: 'demo.car.citySedan',
      categoryId: 'sedan',
      seats: 5,
      fuelKey: 'petrol',
      transmissionKey: 'automatic',
      ac: true,
      demoPricePerDay: 4200,
    ),
    Car(
      id: 'trail-suv',
      nameKey: 'demo.car.trailSuv',
      categoryId: 'suv',
      seats: 7,
      fuelKey: 'diesel',
      transmissionKey: 'manual',
      ac: true,
      demoPricePerDay: 5600,
    ),
    Car(
      id: 'family-muv',
      nameKey: 'demo.car.familyMuv',
      categoryId: 'muv',
      seats: 7,
      fuelKey: 'diesel',
      transmissionKey: 'automatic',
      ac: true,
      demoPricePerDay: 5200,
    ),
    Car(
      id: 'executive-luxury',
      nameKey: 'demo.car.executiveLuxury',
      categoryId: 'luxury',
      seats: 4,
      fuelKey: 'petrol',
      transmissionKey: 'automatic',
      ac: true,
      demoPricePerDay: 9800,
    ),
    Car(
      id: 'signature-premium',
      nameKey: 'demo.car.signaturePremium',
      categoryId: 'premium',
      seats: 5,
      fuelKey: 'petrol',
      transmissionKey: 'automatic',
      ac: true,
      demoPricePerDay: 7600,
    ),
    Car(
      id: 'electric-city',
      nameKey: 'demo.car.electricCity',
      categoryId: 'hatchback',
      seats: 5,
      fuelKey: 'electric',
      transmissionKey: 'automatic',
      ac: true,
      demoPricePerDay: 3900,
    ),
    Car(
      id: 'tourer-van',
      nameKey: 'demo.car.tourerVan',
      categoryId: 'other',
      seats: 9,
      fuelKey: 'diesel',
      transmissionKey: 'manual',
      ac: true,
      demoPricePerDay: 6400,
    ),
  ];

  static const List<Destination> destinations = <Destination>[
    Destination(
      id: 'jaipur',
      nameKey: 'home.destinations.jaipur',
      taglineKey: 'home.destinations.jaipurTag',
      icon: Icons.fort_outlined,
    ),
    Destination(
      id: 'delhi',
      nameKey: 'home.destinations.delhi',
      taglineKey: 'home.destinations.delhiTag',
      icon: Icons.location_city_outlined,
    ),
    Destination(
      id: 'agra',
      nameKey: 'home.destinations.agra',
      taglineKey: 'home.destinations.agraTag',
      icon: Icons.account_balance_outlined,
    ),
    Destination(
      id: 'udaipur',
      nameKey: 'home.destinations.udaipur',
      taglineKey: 'home.destinations.udaipurTag',
      icon: Icons.water_outlined,
    ),
    Destination(
      id: 'mumbai',
      nameKey: 'home.destinations.mumbai',
      taglineKey: 'home.destinations.mumbaiTag',
      icon: Icons.apartment_outlined,
    ),
    Destination(
      id: 'goa',
      nameKey: 'home.destinations.goa',
      taglineKey: 'home.destinations.goaTag',
      icon: Icons.beach_access_outlined,
    ),
    Destination(
      id: 'manali',
      nameKey: 'home.destinations.manali',
      taglineKey: 'home.destinations.manaliTag',
      icon: Icons.landscape_outlined,
    ),
    Destination(
      id: 'varanasi',
      nameKey: 'home.destinations.varanasi',
      taglineKey: 'home.destinations.varanasiTag',
      icon: Icons.temple_hindu_outlined,
    ),
  ];

  static const List<NotificationItem> notifications = <NotificationItem>[
    NotificationItem(
      id: 'n1',
      type: NotificationType.booking,
      titleKey: 'notifications.item1.title',
      bodyKey: 'notifications.item1.body',
      timeKey: 'notifications.item1.time',
    ),
    NotificationItem(
      id: 'n2',
      type: NotificationType.payment,
      titleKey: 'notifications.item2.title',
      bodyKey: 'notifications.item2.body',
      timeKey: 'notifications.item2.time',
      read: true,
    ),
    NotificationItem(
      id: 'n3',
      type: NotificationType.partner,
      titleKey: 'notifications.item3.title',
      bodyKey: 'notifications.item3.body',
      timeKey: 'notifications.item3.time',
    ),
    NotificationItem(
      id: 'n4',
      type: NotificationType.admin,
      titleKey: 'notifications.item4.title',
      bodyKey: 'notifications.item4.body',
      timeKey: 'notifications.item4.time',
      read: true,
    ),
  ];

  static const List<DemoBooking> bookings = <DemoBooking>[
    DemoBooking(
      id: 'BK-1024',
      pickupKey: 'home.destinations.jaipur',
      dropKey: 'home.destinations.udaipur',
      carNameKey: 'demo.car.signaturePremium',
      dateLabel: '12 Dec 2026',
      status: BookingStatus.upcoming,
    ),
    DemoBooking(
      id: 'BK-1019',
      pickupKey: 'home.destinations.delhi',
      dropKey: 'home.destinations.agra',
      carNameKey: 'demo.car.citySedan',
      dateLabel: '28 Nov 2026',
      status: BookingStatus.completed,
    ),
    DemoBooking(
      id: 'BK-1007',
      pickupKey: 'home.destinations.mumbai',
      dropKey: 'home.destinations.goa',
      carNameKey: 'demo.car.trailSuv',
      dateLabel: '04 Nov 2026',
      status: BookingStatus.cancelled,
    ),
  ];

  static List<Car> get featuredCars => cars.take(3).toList(growable: false);

  static Car? carById(String? id) {
    if (id == null) return null;
    for (final Car car in cars) {
      if (car.id == id) return car;
    }
    return null;
  }

  static CarCategory categoryById(String id) {
    return categories.firstWhere(
      (CarCategory category) => category.id == id,
      orElse: () => categories.last,
    );
  }
}
