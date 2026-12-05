/// English UI strings for SAFARGOO.
///
/// Keep this map in sync with [appStringsHi]. A test asserts key parity.
const Map<String, String> appStringsEn = <String, String>{
  // ---------------------------------------------------------------------------
  // App & common
  // ---------------------------------------------------------------------------
  'app.name': 'SAFARGOO',
  'app.tagline': 'Your Journey, Your Way.',
  'app.description': 'All-India car rental and travel discovery platform.',

  'common.home': 'Home',
  'common.exploreCars': 'Explore Cars',
  'common.bookings': 'Bookings',
  'common.about': 'About',
  'common.support': 'Support',
  'common.login': 'Login',
  'common.register': 'Register',
  'common.logout': 'Logout',
  'common.language': 'Language',
  'common.english': 'English',
  'common.hindi': 'हिन्दी',
  'common.theme': 'Theme',
  'common.light': 'Light',
  'common.dark': 'Dark',
  'common.systemDefault': 'System Default',
  'common.settings': 'Settings',
  'common.profile': 'Profile',
  'common.notifications': 'Notifications',
  'common.search': 'Search',
  'common.searchCars': 'Search Cars',
  'common.viewDetails': 'View Details',
  'common.viewAll': 'View all',
  'common.next': 'Next',
  'common.skip': 'Skip',
  'common.getStarted': 'Get Started',
  'common.back': 'Back',
  'common.continueLabel': 'Continue',
  'common.cancel': 'Cancel',
  'common.save': 'Save',
  'common.saveChanges': 'Save Changes',
  'common.edit': 'Edit',
  'common.editProfile': 'Edit Profile',
  'common.submit': 'Submit',
  'common.close': 'Close',
  'common.retry': 'Retry',
  'common.loading': 'Loading…',
  'common.comingSoon': 'Coming soon',
  'common.uiPreview': 'UI preview',
  'common.demoData': 'Demo data',
  'common.required': 'Required',
  'common.optional': 'Optional',
  'common.all': 'All',
  'common.from': 'From',
  'common.to': 'To',
  'common.date': 'Date',
  'common.status': 'Status',
  'common.actions': 'Actions',
  'common.name': 'Name',
  'common.email': 'Email',
  'common.mobile': 'Mobile number',
  'common.address': 'Address',
  'common.city': 'City',
  'common.state': 'State',
  'common.pincode': 'PIN code',
  'common.password': 'Password',
  'common.confirmPassword': 'Confirm password',
  'common.fullName': 'Full name',
  'common.filters': 'Filters',
  'common.sortBy': 'Sort by',
  'common.clear': 'Clear',
  'common.apply': 'Apply',
  'common.done': 'Done',
  'common.results': 'results',
  'common.noResults': 'No results',
  'common.somethingWentWrong': 'Something went wrong',
  'common.tryAgain': 'Try again',
  'common.copyright': '© {year} SAFARGOO. All rights reserved.',
  'common.madeInIndia': 'Designed for journeys across India.',
  'common.previewNotice':
      'This screen is a Phase 1 UI preview. Live services are not connected yet.',
  'common.notConnected': 'Not connected in this preview.',
  'common.roleDashboards': 'Role dashboards',
  'common.roleDashboardsPreview': 'Role dashboards (UI preview)',
  'common.viewDashboard': 'View dashboard',
  'common.closeMenu': 'Close menu',
  'common.openMenu': 'Open menu',
  'common.chooseLanguage': 'Choose language',
  'common.india': 'India',
  'common.showingResults': 'Showing {count} of {total}',
  'common.perDay': 'per day',

  // Validation
  'validation.required': 'This field is required.',
  'validation.name': 'Enter a valid name.',
  'validation.email': 'Enter a valid email address.',
  'validation.mobile': 'Enter a valid 10-digit Indian mobile number.',
  'validation.password': 'Use at least 8 characters.',
  'validation.confirm': 'Passwords do not match.',
  'validation.pincode': 'Enter a valid 6-digit PIN code.',
  'validation.number': 'Enter a valid number.',
  'validation.minLength': 'Enter at least {count} characters.',
  'validation.maxLength': 'Use no more than {count} characters.',
  'validation.date': 'Choose a date.',

  // ---------------------------------------------------------------------------
  // Splash
  // ---------------------------------------------------------------------------
  'splash.loading': 'Preparing your journey…',
  'splash.tagline': 'Your Journey, Your Way.',

  // ---------------------------------------------------------------------------
  // Onboarding
  // ---------------------------------------------------------------------------
  'onboarding.slide1.title': 'Explore Cars Across India',
  'onboarding.slide1.body':
      'Discover the right car for every kind of trip — from city drives to Himalayan escapes.',
  'onboarding.slide2.title': 'Plan Your Journey Easily',
  'onboarding.slide2.body':
      'Choose your route, dates and trip type in one clear, guided flow.',
  'onboarding.slide3.title': 'Travel With SAFARGOO',
  'onboarding.slide3.body':
      'A premium, transparent car rental experience built for travellers across India.',
  'onboarding.step': 'Step {current} of {total}',
  'onboarding.next': 'Next',
  'onboarding.getStarted': 'Get Started',
  'onboarding.skip': 'Skip',

  // ---------------------------------------------------------------------------
  // Home — hero
  // ---------------------------------------------------------------------------
  'home.hero.badge': 'All-India car rental & travel discovery',
  'home.hero.title': 'Your Journey, Your Way.',
  'home.hero.subtitle':
      'Find the right car for your next trip across India.',
  'home.hero.explore': 'Explore Cars',
  'home.hero.howItWorks': 'How it works',
  'home.hero.chip1': 'All-India travel discovery',
  'home.hero.chip2': 'Multiple car categories',
  'home.hero.chip3': 'Transparent journey',
  'home.hero.mapBadge': 'INDIA · ROAD TRIPS',
  'home.hero.cardNote':
      'Live inventory and pricing will connect in a later phase.',

  // ---------------------------------------------------------------------------
  // Home — trip search
  // ---------------------------------------------------------------------------
  'home.search.title': 'Plan your trip',
  'home.search.subtitle': "Tell us where you're headed.",
  'home.search.pickup': 'Pickup location',
  'home.search.pickupHint': 'e.g. Jaipur',
  'home.search.drop': 'Drop location',
  'home.search.dropHint': 'e.g. Udaipur',
  'home.search.travelDate': 'Travel date',
  'home.search.returnDate': 'Return date',
  'home.search.tripType': 'Trip type',
  'home.search.oneWay': 'One way',
  'home.search.roundTrip': 'Round trip',
  'home.search.localRental': 'Local rental',
  'home.search.outstation': 'Outstation',
  'home.search.selectDate': 'Select date',
  'home.search.button': 'Search Cars',
  'home.search.requiredPickup': 'Enter a pickup location.',
  'home.search.requiredDate': 'Choose a travel date.',
  'home.search.demoNote':
      'Search is a UI preview — no live inventory is queried.',

  // ---------------------------------------------------------------------------
  // Home — categories
  // ---------------------------------------------------------------------------
  'home.categories.eyebrow': 'Browse by category',
  'home.categories.title': 'A car for every journey',
  'home.categories.subtitle':
      'From efficient city hatchbacks to premium SUVs for long road trips.',
  'home.categories.hatchback': 'Hatchback',
  'home.categories.sedan': 'Sedan',
  'home.categories.suv': 'SUV',
  'home.categories.muv': 'MUV',
  'home.categories.luxury': 'Luxury',
  'home.categories.premium': 'Premium',
  'home.categories.other': 'Other',
  'home.categories.viewCars': 'View cars',

  // ---------------------------------------------------------------------------
  // Home — featured cars
  // ---------------------------------------------------------------------------
  'home.featured.eyebrow': 'Featured preview',
  'home.featured.title': 'Cars worth considering',
  'home.featured.subtitle':
      'A small demonstration selection from the SAFARGOO design system.',
  'home.featured.demoNote':
      'Demo presentation data — live inventory is not connected.',
  'home.featured.seats': '{count} seats',
  'home.featured.fuel': 'Fuel',
  'home.featured.transmission': 'Transmission',
  'home.featured.ac': 'AC',
  'home.featured.acYes': 'Air conditioned',
  'home.featured.petrol': 'Petrol',
  'home.featured.diesel': 'Diesel',
  'home.featured.electric': 'Electric',
  'home.featured.cng': 'CNG',
  'home.featured.manual': 'Manual',
  'home.featured.automatic': 'Automatic',
  'home.featured.viewDetails': 'View details',

  // Demo car names (presentation data only)
  'demo.car.urbanHatchback': 'Urban Hatchback',
  'demo.car.citySedan': 'City Sedan',
  'demo.car.trailSuv': 'Trail SUV',
  'demo.car.familyMuv': 'Family MUV',
  'demo.car.executiveLuxury': 'Executive Luxury',
  'demo.car.signaturePremium': 'Signature Premium',
  'demo.car.electricCity': 'Electric City',
  'demo.car.tourerVan': 'Tourer Van',

  // ---------------------------------------------------------------------------
  // Home — destinations
  // ---------------------------------------------------------------------------
  'home.destinations.eyebrow': 'Travel inspiration',
  'home.destinations.title': 'Popular destinations',
  'home.destinations.subtitle':
      'Journey ideas across India — curated for your next escape.',
  'home.destinations.explore': 'Explore',
  'home.destinations.jaipur': 'Jaipur',
  'home.destinations.delhi': 'Delhi',
  'home.destinations.agra': 'Agra',
  'home.destinations.udaipur': 'Udaipur',
  'home.destinations.mumbai': 'Mumbai',
  'home.destinations.goa': 'Goa',
  'home.destinations.manali': 'Manali',
  'home.destinations.varanasi': 'Varanasi',
  'home.destinations.jaipurTag': 'The Pink City',
  'home.destinations.delhiTag': "The capital's rhythm",
  'home.destinations.agraTag': 'A monument to love',
  'home.destinations.udaipurTag': 'City of lakes',
  'home.destinations.mumbaiTag': 'The coastal metropolis',
  'home.destinations.goaTag': 'Sun, sand and sea',
  'home.destinations.manaliTag': 'Himalayan escape',
  'home.destinations.varanasiTag': 'Timeless ghats',

  // ---------------------------------------------------------------------------
  // Home — how it works
  // ---------------------------------------------------------------------------
  'home.how.eyebrow': 'Simple by design',
  'home.how.title': 'How SAFARGOO works',
  'home.how.subtitle': 'Four clear steps from inspiration to the road.',
  'home.how.step1.title': 'Choose your journey',
  'home.how.step1.body': 'Set your route, dates and trip type.',
  'home.how.step2.title': 'Explore available cars',
  'home.how.step2.body': 'Compare categories and vehicle features.',
  'home.how.step3.title': 'Submit a booking request',
  'home.how.step3.body': 'Share your details for a clear review.',
  'home.how.step4.title': 'Enjoy your journey',
  'home.how.step4.body': 'Travel with confidence and support on hand.',

  // ---------------------------------------------------------------------------
  // Home — why choose us
  // ---------------------------------------------------------------------------
  'home.why.eyebrow': 'The SAFARGOO difference',
  'home.why.title': 'Why choose SAFARGOO',
  'home.why.subtitle':
      'Thoughtful design for a calmer, clearer rental experience.',
  'home.why.benefit1.title': 'Easy car discovery',
  'home.why.benefit1.body':
      'Clear categories and filters help you find the right fit.',
  'home.why.benefit2.title': 'Transparent booking journey',
  'home.why.benefit2.body':
      'Every step is explained before you commit.',
  'home.why.benefit3.title': 'Multiple car categories',
  'home.why.benefit3.body':
      'Hatchbacks to luxury — options for every plan.',
  'home.why.benefit4.title': 'Customer-focused experience',
  'home.why.benefit4.body':
      'Support and clarity designed around travellers.',
  'home.why.benefit5.title': 'Travel across India',
  'home.why.benefit5.body':
      'Built for city hops, weekend trips and long journeys.',

  // ---------------------------------------------------------------------------
  // Home — support preview
  // ---------------------------------------------------------------------------
  'home.support.eyebrow': 'Here to help',
  'home.support.title': 'Customer support',
  'home.support.subtitle':
      'Find quick answers or reach out when you need a hand.',
  'home.support.helpCenter': 'Help Center',
  'home.support.helpCenterBody':
      'Browse guides for bookings, vehicles and payments.',
  'home.support.contact': 'Contact support',
  'home.support.contactBody':
      'Contact channels will be published when support goes live.',
  'home.support.faq': 'Frequently asked questions',
  'home.support.faq1.q': 'How do I search for a car?',
  'home.support.faq1.a':
      'Use the trip search card to choose your route, dates and trip type, then explore matching categories.',
  'home.support.faq2.q': 'Can I book through this preview?',
  'home.support.faq2.a':
      'No. Phase 1 is a UI preview. Booking submission and payments arrive in a later phase.',
  'home.support.faq3.q': 'Which languages are supported?',
  'home.support.faq3.a':
      'SAFARGOO currently supports English and Hindi, with more languages planned.',
  'home.support.visit': 'Visit support',

  // ---------------------------------------------------------------------------
  // Home — about preview
  // ---------------------------------------------------------------------------
  'home.about.eyebrow': 'About us',
  'home.about.title': 'Travel, made clearer.',
  'home.about.body':
      'SAFARGOO is an All-India car rental and travel discovery platform. We are building a premium, transparent way to plan journeys — connecting travellers with the right vehicles for every kind of trip.',
  'home.about.point1': 'Designed for travellers across India.',
  'home.about.point2': 'Clear categories, features and journey details.',
  'home.about.point3':
      'A foundation built for a trustworthy marketplace.',
  'home.about.learnMore': 'Learn more',

  // ---------------------------------------------------------------------------
  // Footer
  // ---------------------------------------------------------------------------
  'footer.tagline':
      'A premium All-India car rental and travel discovery platform.',
  'footer.quickLinks': 'Quick links',
  'footer.company': 'Company',
  'footer.legal': 'Legal',
  'footer.contact': 'Contact',
  'footer.contactPlaceholder': 'Contact details will be published soon.',
  'footer.terms': 'Terms & Conditions',
  'footer.privacy': 'Privacy Policy',
  'footer.about': 'About SAFARGOO',
  'footer.support': 'Support',
  'footer.copyright': '© {year} SAFARGOO. All rights reserved.',
  'footer.phase': 'Phase 1 preview',
  'footer.disclaimer':
      'UI preview only. No live bookings, payments or authentication.',

  // ---------------------------------------------------------------------------
  // Cars listing
  // ---------------------------------------------------------------------------
  'cars.listing.title': 'Explore cars',
  'cars.listing.subtitle':
      'Browse demonstration vehicles across every category.',
  'cars.listing.summary': 'Your search',
  'cars.listing.pickup': 'Pickup',
  'cars.listing.drop': 'Drop',
  'cars.listing.date': 'Date',
  'cars.listing.tripType': 'Trip type',
  'cars.listing.category': 'Category',
  'cars.listing.sort': 'Sort by',
  'cars.listing.sortRecommended': 'Recommended',
  'cars.listing.sortName': 'Name (A–Z)',
  'cars.listing.sortSeats': 'Seats (high to low)',
  'cars.listing.results': '{count} cars',
  'cars.listing.empty.title': 'No cars match these filters',
  'cars.listing.empty.body':
      'Try another category or clear your filters to see the full demonstration selection.',
  'cars.listing.clearFilters': 'Clear filters',
  'cars.listing.demoNote':
      'Demo presentation data — live inventory is not connected.',
  'cars.listing.notSpecified': 'Not specified',

  // ---------------------------------------------------------------------------
  // Car details
  // ---------------------------------------------------------------------------
  'cars.details.back': 'Back to cars',
  'cars.details.gallery': 'Gallery',
  'cars.details.galleryNote':
      'Illustrative previews. Real vehicle photography will be added in a later phase.',
  'cars.details.overview': 'Overview',
  'cars.details.features': 'Features',
  'cars.details.description': 'About this car',
  'cars.details.descriptionBody':
      'A {category} designed for comfortable journeys, with seating for {seats} and a practical layout for city drives and longer trips. This is demonstration copy for the Phase 1 UI.',
  'cars.details.owner': 'Owner',
  'cars.details.ownerName': 'SAFARGOO Partner (demo)',
  'cars.details.ownerNote':
      'Owner profiles and verification are not connected in this preview.',
  'cars.details.price': 'Demo price',
  'cars.details.priceValue': '₹{price} / day',
  'cars.details.priceNote':
      'Demonstration price only — not a live quote.',
  'cars.details.book': 'Book this car',
  'cars.details.seats': 'Seating',
  'cars.details.fuel': 'Fuel',
  'cars.details.transmission': 'Transmission',
  'cars.details.ac': 'Air conditioning',
  'cars.details.category': 'Category',
  'cars.details.notFound.title': 'Car not found',
  'cars.details.notFound.body':
      'This demonstration car is not available. Return to the listing to explore other options.',
  'cars.details.interior': 'Interior preview',
  'cars.details.dashboard': 'Dashboard preview',
  'cars.details.rear': 'Rear seat preview',

  // ---------------------------------------------------------------------------
  // Booking
  // ---------------------------------------------------------------------------
  'booking.title': 'Booking request',
  'booking.subtitle':
      'Share your journey and contact details. This is a UI preview.',
  'booking.trip': 'Trip details',
  'booking.customer': 'Customer details',
  'booking.pickup': 'Pickup location',
  'booking.drop': 'Drop location',
  'booking.travelDate': 'Travel date',
  'booking.returnDate': 'Return date',
  'booking.tripType': 'Trip type',
  'booking.distance': 'Approximate distance (km)',
  'booking.distanceHint': 'e.g. 240',
  'booking.distanceNote':
      'Optional — no fare is calculated in this phase.',
  'booking.fullName': 'Full name',
  'booking.mobile': 'Mobile number',
  'booking.email': 'Email address',
  'booking.address': 'Full address',
  'booking.city': 'City',
  'booking.state': 'State',
  'booking.pincode': 'PIN code',
  'booking.review': 'Review Booking',
  'booking.reviewTitle': 'Review your booking request',
  'booking.reviewSubtitle':
      'Check the details below. This preview will not submit a booking.',
  'booking.confirmPreview': 'Close preview',
  'booking.previewNotice':
      'No booking has been created. Booking submission, pricing and payments arrive in a later phase.',
  'booking.summaryTrip': 'Trip',
  'booking.summaryContact': 'Contact',
  'booking.validation.pickup': 'Enter a pickup location.',
  'booking.validation.drop': 'Enter a drop location.',
  'booking.validation.date': 'Choose a travel date.',
  'booking.validation.name': 'Enter your full name.',
  'booking.validation.mobile': 'Enter a valid 10-digit Indian mobile number.',
  'booking.validation.email': 'Enter a valid email address.',
  'booking.validation.address': 'Enter your full address.',
  'booking.validation.city': 'Enter your city.',
  'booking.validation.state': 'Enter your state.',
  'booking.validation.pincode': 'Enter a valid 6-digit PIN code.',
  'booking.validation.distance': 'Enter a valid distance in kilometres.',

  // ---------------------------------------------------------------------------
  // Authentication — login
  // ---------------------------------------------------------------------------
  'auth.login.title': 'Welcome back',
  'auth.login.subtitle':
      'Sign in to continue your journey with SAFARGOO.',
  'auth.login.identifier': 'Mobile number or email',
  'auth.login.identifierHint': 'Enter mobile number or email',
  'auth.login.password': 'Password',
  'auth.login.forgot': 'Forgot password?',
  'auth.login.button': 'Login',
  'auth.login.noAccount': 'New to SAFARGOO?',
  'auth.login.registerLink': 'Create an account',
  'auth.login.demoNotice':
      'Authentication is not connected in Phase 1. No credentials are stored or verified.',
  'auth.login.previewDashboard': 'Open customer dashboard preview',
  'auth.login.validation.identifier':
      'Enter your mobile number or email.',
  'auth.login.validation.password': 'Enter your password.',
  'auth.login.remember': 'Remember me',

  // ---------------------------------------------------------------------------
  // Authentication — register
  // ---------------------------------------------------------------------------
  'auth.register.title': 'Create your account',
  'auth.register.subtitle':
      'Join SAFARGOO as a customer, car owner or partner.',
  'auth.register.fullName': 'Full name',
  'auth.register.mobile': 'Mobile number',
  'auth.register.email': 'Email address',
  'auth.register.password': 'Password',
  'auth.register.confirm': 'Confirm password',
  'auth.register.address': 'Address',
  'auth.register.city': 'City',
  'auth.register.state': 'State',
  'auth.register.pincode': 'PIN code',
  'auth.register.userType': 'I am a',
  'auth.register.customer': 'Customer',
  'auth.register.carOwner': 'Car Owner',
  'auth.register.partner': 'Partner',
  'auth.register.button': 'Create Account',
  'auth.register.haveAccount': 'Already have an account?',
  'auth.register.loginLink': 'Login',
  'auth.register.demoNotice':
      'Registration is a UI preview. No account is created and no OTP is sent.',
  'auth.register.adminNotice':
      'Admin and Master Admin accounts are provisioned internally and cannot be registered publicly.',
  'auth.register.validation.fullName': 'Enter your full name.',
  'auth.register.validation.password': 'Use at least 8 characters.',
  'auth.register.validation.confirm': 'Passwords do not match.',

  // ---------------------------------------------------------------------------
  // Authentication — forgot password
  // ---------------------------------------------------------------------------
  'auth.forgot.title': 'Reset password',
  'auth.forgot.subtitle':
      'Enter your email address to receive reset instructions.',
  'auth.forgot.email': 'Email address',
  'auth.forgot.button': 'Send reset link',
  'auth.forgot.back': 'Back to login',
  'auth.forgot.demoNotice':
      'Password reset is not connected in this phase.',

  // ---------------------------------------------------------------------------
  // Profile
  // ---------------------------------------------------------------------------
  'profile.title': 'My profile',
  'profile.subtitle': 'Manage your personal and contact details.',
  'profile.photo': 'Profile photo',
  'profile.changePhoto': 'Change photo',
  'profile.personal': 'Personal details',
  'profile.contact': 'Contact details',
  'profile.demoNotice':
      'Profile data is demonstration content and is not saved to a backend.',
  'profile.saved': 'Profile preview saved locally.',
  'profile.photoNotice': 'Photo upload is not connected in this preview.',
  'profile.memberSince': 'Member since {year}',
  'profile.demoName': 'Aarav Sharma',
  'profile.demoEmail': 'aarav.sharma@example.com',
  'profile.demoMobile': '98765 43210',
  'profile.demoAddress': '24 Lake View Road',
  'profile.demoCity': 'Jaipur',
  'profile.demoState': 'Rajasthan',
  'profile.demoPin': '302001',

  // ---------------------------------------------------------------------------
  // Notifications
  // ---------------------------------------------------------------------------
  'notifications.title': 'Notifications',
  'notifications.subtitle':
      'Booking updates, tasks and announcements in one place.',
  'notifications.markAllRead': 'Mark all as read',
  'notifications.empty.title': "You're all caught up",
  'notifications.empty.body':
      'New updates will appear here when live services are connected.',
  'notifications.demoNotice': 'Sample notifications for UI preview only.',
  'notifications.type.booking': 'Booking',
  'notifications.type.payment': 'Payment',
  'notifications.type.owner': 'Car owner',
  'notifications.type.partner': 'Partner',
  'notifications.type.admin': 'Announcement',
  'notifications.item1.title': 'Booking request received',
  'notifications.item1.body':
      'Your demo booking request for a premium SUV has been recorded for preview.',
  'notifications.item1.time': '2 hours ago',
  'notifications.item2.title': 'Payment updates coming soon',
  'notifications.item2.body':
      'Secure payment flows will be introduced in a later phase.',
  'notifications.item2.time': '5 hours ago',
  'notifications.item3.title': 'New owner task',
  'notifications.item3.body':
      'A demonstration task has been assigned to the partner team.',
  'notifications.item3.time': 'Yesterday',
  'notifications.item4.title': 'Platform announcement',
  'notifications.item4.body':
      'Welcome to the SAFARGOO Phase 1 UI preview.',
  'notifications.item4.time': '2 days ago',

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------
  'settings.title': 'Settings',
  'settings.subtitle': 'Personalise your SAFARGOO experience.',
  'settings.language': 'Language',
  'settings.languageDesc': 'Choose the language used across the app.',
  'settings.theme': 'Theme',
  'settings.themeDesc': 'Switch between light, dark or system appearance.',
  'settings.account': 'Account',
  'settings.accountDesc': 'Manage your profile and sign-in details.',
  'settings.notifications': 'Notification preferences',
  'settings.notificationsDesc':
      'Preview controls for booking and account updates.',
  'settings.notifBooking': 'Booking updates',
  'settings.notifBookingDesc': 'Status changes and journey reminders.',
  'settings.notifPromotions': 'Offers and inspiration',
  'settings.notifPromotionsDesc': 'Travel ideas and seasonal updates.',
  'settings.notifAccount': 'Account activity',
  'settings.notifAccountDesc': 'Security and account notices.',
  'settings.privacy': 'Privacy Policy',
  'settings.terms': 'Terms & Conditions',
  'settings.about': 'About SAFARGOO',
  'settings.version': 'Version {version}',
  'settings.saved': 'Preference saved.',
  'settings.demoNotice':
      'Preferences are stored on this device only. Notification toggles are UI previews.',
  'settings.legal': 'Legal & information',
  'settings.preview': 'Preview',
  'settings.reset': 'Reset preferences',
  'settings.resetDone': 'Preferences reset to defaults.',

  // ---------------------------------------------------------------------------
  // Support page
  // ---------------------------------------------------------------------------
  'support.title': 'Support',
  'support.subtitle': 'Guidance for every step of your journey.',
  'support.helpCenter.title': 'Help Center',
  'support.helpCenter.body':
      'Step-by-step guidance for searching, comparing and planning with SAFARGOO.',
  'support.contact.title': 'Contact support',
  'support.contact.body':
      'Support channels will be published here once the service goes live. No phone number, email address or WhatsApp contact is invented in this preview.',
  'support.faq.title': 'Frequently asked questions',
  'support.faq.subtitle': 'Quick answers about the Phase 1 preview.',
  'support.status.title': 'Service status',
  'support.status.body':
      'Phase 1 is a UI preview. Authentication, inventory, bookings and payments are not connected.',
  'support.response':
      'Typical response times will be published when support launches.',

  // ---------------------------------------------------------------------------
  // About page
  // ---------------------------------------------------------------------------
  'about.title': 'About SAFARGOO',
  'about.subtitle':
      'A premium All-India car rental and travel discovery platform.',
  'about.mission.title': 'Our mission',
  'about.mission.body':
      'Make car rental discovery across India clearer, calmer and more trustworthy — for travellers, car owners and partners.',
  'about.values.title': "What we're building",
  'about.values.v1.title': 'Clarity first',
  'about.values.v1.body':
      'Transparent categories, features and journey details.',
  'about.values.v2.title': 'Premium by default',
  'about.values.v2.body':
      'A considered interface that respects your time.',
  'about.values.v3.title': 'Built for India',
  'about.values.v3.body':
      'Designed for city drives, weekend escapes and long journeys.',
  'about.phase.title': 'Phase 1 preview',
  'about.phase.body':
      'This release establishes the SAFARGOO brand, design system, navigation and complete UI foundation. Live services are intentionally not connected.',
  'about.disclaimer':
      'SAFARGOO is in active development. Features, availability and pricing shown in this preview are illustrative.',

  // ---------------------------------------------------------------------------
  // Legal
  // ---------------------------------------------------------------------------
  'legal.terms.title': 'Terms & Conditions',
  'legal.terms.updated': 'Last updated: Phase 1 preview',
  'legal.terms.body':
      'These Terms & Conditions are placeholder copy for the SAFARGOO Phase 1 UI preview.\n\nSAFARGOO is under active development. No bookings, payments, rentals or transport services are offered through this preview. All vehicle listings, prices, destinations and dashboard records shown in the interface are illustrative demonstration content.\n\nBy using this preview you acknowledge that it is provided for design and evaluation purposes only, without warranties of any kind. Future versions will publish complete commercial terms before any live service is offered.',
  'legal.privacy.title': 'Privacy Policy',
  'legal.privacy.updated': 'Last updated: Phase 1 preview',
  'legal.privacy.body':
      'This Privacy Policy is placeholder copy for the SAFARGOO Phase 1 UI preview.\n\nThis preview does not connect to Firebase or any backend service. It does not create accounts, send OTPs, process payments or store personal information on a server. Profile, booking and dashboard content shown in the interface is demonstration data.\n\nLanguage and theme preferences are stored locally on your device so the interface can remember your choice. A complete privacy policy will be published before any live service is launched.',
  'legal.previewNotice':
      'This is placeholder legal copy for the Phase 1 UI preview and is not legal advice.',

  // ---------------------------------------------------------------------------
  // Roles
  // ---------------------------------------------------------------------------
  'role.customer': 'Customer',
  'role.carOwner': 'Car Owner',
  'role.partner': 'Partner',
  'role.admin': 'Admin',
  'role.masterAdmin': 'Master Admin',
  'role.customerDesc': 'Plan trips, explore cars and manage bookings.',
  'role.carOwnerDesc':
      'List vehicles, manage availability and review requests.',
  'role.partnerDesc':
      'Support customers and coordinate assigned tasks.',
  'role.adminDesc':
      'Oversee users, cars, bookings and platform rates.',
  'role.masterAdminDesc':
      'Govern admins, permissions and platform security.',

  // ---------------------------------------------------------------------------
  // Dashboard — common
  // ---------------------------------------------------------------------------
  'dash.badge': 'UI preview',
  'dash.welcome': 'Welcome back, {name}',
  'dash.welcomeSub': "Here's a preview of your {role} workspace.",
  'dash.overview': 'Overview',
  'dash.quickActions': 'Quick actions',
  'dash.recentActivity': 'Recent activity',
  'dash.viewAll': 'View all',
  'dash.demoNotice':
      'Dashboard values are demonstration data. No live records are shown.',
  'dash.sidebarNote': 'Phase 1 UI preview',
  'dash.backToSite': 'Back to SAFARGOO',
  'dash.switchRole': 'Switch role preview',
  'dash.module': 'Module',
  'dash.today': 'Today',
  'dash.thisWeek': 'This week',
  'dash.thisMonth': 'This month',
  'dash.pending': 'Pending',
  'dash.approved': 'Approved',
  'dash.rejected': 'Rejected',
  'dash.active': 'Active',
  'dash.inactive': 'Inactive',
  'dash.completed': 'Completed',
  'dash.cancelled': 'Cancelled',
  'dash.upcoming': 'Upcoming',
  'dash.ongoing': 'Ongoing',
  'dash.searchPlaceholder': 'Search records',
  'dash.filter': 'Filter',
  'dash.export': 'Export',
  'dash.exportPreview': 'Export is a UI preview.',
  'dash.savePreview': 'Changes are not saved — this is a UI preview.',
  'dash.actionPreview': 'This action is a UI preview.',
  'dash.noRecords.title': 'No records yet',
  'dash.noRecords.body':
      'Records will appear here when live services are connected.',
  'dash.table.id': 'ID',
  'dash.table.name': 'Name',
  'dash.table.customer': 'Customer',
  'dash.table.car': 'Car',
  'dash.table.owner': 'Owner',
  'dash.table.date': 'Date',
  'dash.table.amount': 'Amount',
  'dash.table.status': 'Status',
  'dash.table.actions': 'Actions',
  'dash.table.role': 'Role',
  'dash.table.vehicle': 'Vehicle',
  'dash.table.task': 'Task',
  'dash.table.admin': 'Admin',
  'dash.table.lastActive': 'Last active',
  'dash.table.permission': 'Permission',
  'dash.table.event': 'Event',
  'dash.table.time': 'Time',

  // Customer dashboard
  'dash.customer.title': 'Customer dashboard',
  'dash.customer.subtitle':
      'Your trips, saved cars and account at a glance.',
  'dash.customer.myBookings': 'My bookings',
  'dash.customer.bookingHistory': 'Booking history',
  'dash.customer.searchCars': 'Search cars',
  'dash.customer.profile': 'My profile',
  'dash.customer.notifications': 'Notifications',
  'dash.customer.support': 'Support',
  'dash.customer.settings': 'Settings',
  'dash.customer.activeBookings': 'Active bookings',
  'dash.customer.upcomingTrips': 'Upcoming trips',
  'dash.customer.completedTrips': 'Completed trips',
  'dash.customer.savedCars': 'Saved cars',
  'dash.customer.recentBookings': 'Recent bookings',
  'dash.customer.noBookings.title': 'No bookings yet',
  'dash.customer.noBookings.body':
      'When you request a car, your journey will appear here.',
  'dash.customer.explore': 'Explore cars',
  'dash.customer.nextTrip': 'Next trip',
  'dash.customer.nextTripBody':
      'Jaipur → Udaipur · Demo booking · 12 Dec 2026',
  'dash.customer.quickSearch': 'Plan a new journey',
  'dash.customer.quickSearchBody': 'Start with your route and dates.',
  'dash.customer.profileCompletion': 'Profile completion',
  'dash.customer.profileCompletionBody':
      'Add the remaining details to complete your profile preview.',

  // Owner dashboard
  'dash.owner.title': 'Car owner dashboard',
  'dash.owner.subtitle':
      'Manage your vehicles, availability and requests.',
  'dash.owner.myCars': 'My cars',
  'dash.owner.addCar': 'Add car',
  'dash.owner.editCar': 'Edit car',
  'dash.owner.carImages': 'Car images',
  'dash.owner.availability': 'Availability',
  'dash.owner.bookingRequests': 'Booking requests',
  'dash.owner.earnings': 'Earnings',
  'dash.owner.profile': 'Owner profile',
  'dash.owner.totalCars': 'Total cars',
  'dash.owner.activeListings': 'Active listings',
  'dash.owner.pendingRequests': 'Pending requests',
  'dash.owner.monthlyEarnings': 'Monthly earnings (demo)',
  'dash.owner.addCarTitle': 'Add a new car',
  'dash.owner.addCarBody':
      'Enter the vehicle details for your listing preview.',
  'dash.owner.carName': 'Car name',
  'dash.owner.brand': 'Brand',
  'dash.owner.model': 'Model',
  'dash.owner.year': 'Year',
  'dash.owner.category': 'Category',
  'dash.owner.seats': 'Seats',
  'dash.owner.fuel': 'Fuel',
  'dash.owner.transmission': 'Transmission',
  'dash.owner.registration': 'Registration number',
  'dash.owner.description': 'Description',
  'dash.owner.saveCar': 'Save car',
  'dash.owner.uploadImages': 'Upload images',
  'dash.owner.uploadNote':
      'Drag and drop is disabled in this preview. Image upload is not connected.',
  'dash.owner.availabilityTitle': 'Set availability',
  'dash.owner.availableFrom': 'Available from',
  'dash.owner.availableTo': 'Available to',
  'dash.owner.saveAvailability': 'Save availability',
  'dash.owner.requestsTitle': 'Booking requests',
  'dash.owner.accept': 'Accept',
  'dash.owner.decline': 'Decline',
  'dash.owner.earningsTitle': 'Earnings overview',
  'dash.owner.earningsNote':
      'Demonstration earnings only — no payments are processed.',
  'dash.owner.earningsThisMonth': 'This month',
  'dash.owner.earningsLastMonth': 'Last month',
  'dash.owner.earningsAvg': 'Avg. per booking',
  'dash.owner.earningsPayouts': 'Upcoming payouts',
  'dash.owner.profileTitle': 'Owner profile',
  'dash.owner.profileBody':
      'Business and contact details for your owner account.',

  // Partner dashboard
  'dash.partner.title': 'Partner dashboard',
  'dash.partner.subtitle': 'Coordinate tasks and support travellers.',
  'dash.partner.assignedTasks': 'Assigned tasks',
  'dash.partner.bookingAssistance': 'Booking assistance',
  'dash.partner.customerAssistance': 'Customer assistance',
  'dash.partner.bookingOverview': 'Booking overview',
  'dash.partner.activity': 'Partner activity',
  'dash.partner.profile': 'Partner profile',
  'dash.partner.tasksAssigned': 'Tasks assigned',
  'dash.partner.tasksCompleted': 'Tasks completed',
  'dash.partner.pendingTasks': 'Pending tasks',
  'dash.partner.avgResponse': 'Avg. response time',
  'dash.partner.acceptTask': 'Accept task',
  'dash.partner.completeTask': 'Mark complete',
  'dash.partner.taskTitle': 'Task',
  'dash.partner.taskCustomer': 'Customer',
  'dash.partner.taskDue': 'Due',
  'dash.partner.assistTitle': 'Booking assistance',
  'dash.partner.assistBody':
      'Help customers complete their booking journey.',
  'dash.partner.customerTitle': 'Customer assistance',
  'dash.partner.customerBody':
      'Support requests routed to the partner team.',
  'dash.partner.activityTitle': 'Partner activity',
  'dash.partner.profileTitle': 'Partner profile',
  'dash.partner.profileBody':
      'Contact and service details for your partner account.',

  // Admin dashboard
  'dash.admin.title': 'Admin dashboard',
  'dash.admin.subtitle':
      'Oversee platform operations and marketplace quality.',
  'dash.admin.users': 'User management',
  'dash.admin.customers': 'Customer management',
  'dash.admin.cars': 'Car management',
  'dash.admin.bookings': 'Booking management',
  'dash.admin.categories': 'Car categories',
  'dash.admin.globalRates': 'Global rate settings',
  'dash.admin.categoryRates': 'Category-wise rates',
  'dash.admin.reports': 'Reports',
  'dash.admin.platformSettings': 'Platform settings',
  'dash.admin.totalUsers': 'Total users',
  'dash.admin.totalCars': 'Total cars',
  'dash.admin.totalBookings': 'Total bookings',
  'dash.admin.pendingApprovals': 'Pending approvals',
  'dash.admin.activePartners': 'Active partners',
  'dash.admin.revenue': 'Revenue (demo)',
  'dash.admin.userManagementTitle': 'User management',
  'dash.admin.userManagementBody':
      'Review customers, owners and partners.',
  'dash.admin.customerManagementTitle': 'Customer management',
  'dash.admin.carManagementTitle': 'Car management',
  'dash.admin.bookingManagementTitle': 'Booking management',
  'dash.admin.categoriesTitle': 'Car categories',
  'dash.admin.globalRatesTitle': 'Global rate settings',
  'dash.admin.globalRatesBody':
      'Platform-wide defaults for demonstration.',
  'dash.admin.baseRate': 'Base rate per day',
  'dash.admin.perKmRate': 'Per kilometre rate',
  'dash.admin.driverAllowance': 'Driver allowance',
  'dash.admin.nightCharge': 'Night charge',
  'dash.admin.saveRates': 'Save rate settings',
  'dash.admin.rateNote':
      'Rate changes are disabled in this preview. No pricing is applied.',
  'dash.admin.categoryRatesTitle': 'Category-wise rates',
  'dash.admin.categoryRatesBody':
      'Configure demonstration rates for each vehicle category.',
  'dash.admin.reportsTitle': 'Reports',
  'dash.admin.reportsBody':
      'Preview booking, user and revenue reporting.',
  'dash.admin.period': 'Period',
  'dash.admin.exportReport': 'Export report',
  'dash.admin.platformSettingsTitle': 'Platform settings',
  'dash.admin.platformSettingsBody':
      'General marketplace configuration preview.',
  'dash.admin.registration': 'Open registrations',
  'dash.admin.maintenance': 'Maintenance mode',
  'dash.admin.approval': 'Manual car approval',
  'dash.admin.saveSettings': 'Save settings',

  // Master admin dashboard
  'dash.master.title': 'Master Admin dashboard',
  'dash.master.subtitle':
      'Govern administrators, permissions and platform security.',
  'dash.master.admins': 'Manage admins',
  'dash.master.permissions': 'Permission management',
  'dash.master.activity': 'Admin activity',
  'dash.master.configuration': 'Platform configuration',
  'dash.master.audit': 'Security audit logs',
  'dash.master.totalAdmins': 'Total admins',
  'dash.master.activeAdmins': 'Active admins',
  'dash.master.securityEvents': 'Security events',
  'dash.master.lastReview': 'Last access review',
  'dash.master.adminAccountsTitle': 'Admin accounts',
  'dash.master.adminAccountsBody':
      'Internal admin accounts and their current status.',
  'dash.master.permissionsTitle': 'Permission management',
  'dash.master.permissionsBody':
      'Demonstration permission matrix. UI-only and not a security control.',
  'dash.master.activityTitle': 'Admin activity',
  'dash.master.configurationTitle': 'Platform configuration',
  'dash.master.configurationBody':
      'Master-level configuration preview.',
  'dash.master.auditTitle': 'Security audit logs',
  'dash.master.auditBody':
      'Demonstration audit trail. No live security events are shown.',
  'dash.master.permissionUsers': 'Users',
  'dash.master.permissionCars': 'Cars',
  'dash.master.permissionBookings': 'Bookings',
  'dash.master.permissionRates': 'Rates',
  'dash.master.permissionAdmins': 'Admins',
  'dash.master.permissionAudit': 'Audit',
  'dash.master.grant': 'Grant',
  'dash.master.revoke': 'Revoke',
  'dash.master.noAccess': 'No access',
  'dash.master.fullAccess': 'Full access',
  'dash.master.readOnly': 'Read only',
  'dash.master.auditNote':
      'Audit logs are illustrative and stored nowhere.',
  'dash.master.manageAdmin': 'Manage',
  'dash.master.auditEvent': 'Event',
  'dash.master.auditActor': 'Actor',
  'dash.master.auditTime': 'Time',

  // ---------------------------------------------------------------------------
  // Errors
  // ---------------------------------------------------------------------------
  'error.title': 'Page not found',
  'error.body':
      "The page you're looking for doesn't exist or has moved.",
  'error.home': 'Go to home',
  'error.route': 'Route: {path}',
};
