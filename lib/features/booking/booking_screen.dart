import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_date_field.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/car.dart';

/// Booking request form.
///
/// Validation is real; submission is a preview dialog only. No booking is
/// created and no data leaves the device.
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, this.carId});

  final String? carId;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _pickup = TextEditingController();
  final TextEditingController _drop = TextEditingController();
  final TextEditingController _distance = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _pincode = TextEditingController();

  DateTime? _travelDate;
  DateTime? _returnDate;
  String _tripType = 'oneWay';

  @override
  void initState() {
    super.initState();
    _name.text = 'Aarav Sharma';
  }

  @override
  void dispose() {
    _pickup.dispose();
    _drop.dispose();
    _distance.dispose();
    _name.dispose();
    _mobile.dispose();
    _email.dispose();
    _address.dispose();
    _city.dispose();
    _state.dispose();
    _pincode.dispose();
    super.dispose();
  }

  Future<void> _review() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      showPreviewSnackBar(
        context,
        AppLocalizations.of(context).get('common.somethingWentWrong'),
      );
      return;
    }
    final AppLocalizations l10n = AppLocalizations.of(context);
    await showPreviewDialog(
      context,
      title: l10n.get('booking.reviewTitle'),
      message:
          '${l10n.get('booking.reviewSubtitle')}\n\n${l10n.get('booking.previewNotice')}',
      closeLabel: l10n.get('booking.confirmPreview'),
      icon: Icons.fact_check_outlined,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Car? car = DemoData.carById(widget.carId);

    final Widget tripCard = AppSectionCard(
      title: l10n.get('booking.trip'),
      description: l10n.get('booking.subtitle'),
      child: Column(
        children: <Widget>[
          _TwoColumn(
            left: AppTextField(
              controller: _pickup,
              label: l10n.get('booking.pickup'),
              prefixIcon: Icons.trip_origin_rounded,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('booking.validation.pickup'),
              ),
            ),
            right: AppTextField(
              controller: _drop,
              label: l10n.get('booking.drop'),
              prefixIcon: Icons.place_outlined,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('booking.validation.drop'),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _TwoColumn(
            left: AppDateField(
              label: l10n.get('booking.travelDate'),
              hint: l10n.get('home.search.selectDate'),
              prefixIcon: Icons.calendar_month_outlined,
              isRequired: true,
              initialValue: _travelDate,
              onChanged: (DateTime value) =>
                  setState(() => _travelDate = value),
              validator: (DateTime? value) => value == null
                  ? l10n.get('booking.validation.date')
                  : null,
            ),
            right: AppDateField(
              label: l10n.get('booking.returnDate'),
              hint: l10n.get('home.search.selectDate'),
              prefixIcon: Icons.event_repeat_outlined,
              initialValue: _returnDate,
              onChanged: (DateTime value) =>
                  setState(() => _returnDate = value),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _TwoColumn(
            left: AppDropdownField<String>(
              label: l10n.get('booking.tripType'),
              prefixIcon: Icons.route_outlined,
              initialValue: _tripType,
              options: <AppDropdownOption<String>>[
                AppDropdownOption<String>(
                  value: 'oneWay',
                  label: l10n.get('home.search.oneWay'),
                ),
                AppDropdownOption<String>(
                  value: 'roundTrip',
                  label: l10n.get('home.search.roundTrip'),
                ),
                AppDropdownOption<String>(
                  value: 'local',
                  label: l10n.get('home.search.localRental'),
                ),
                AppDropdownOption<String>(
                  value: 'outstation',
                  label: l10n.get('home.search.outstation'),
                ),
              ],
              onChanged: (String? value) =>
                  setState(() => _tripType = value ?? 'oneWay'),
            ),
            right: AppTextField(
              controller: _distance,
              label: l10n.get('booking.distance'),
              hint: l10n.get('booking.distanceHint'),
              helperText: l10n.get('booking.distanceNote'),
              prefixIcon: Icons.straighten_rounded,
              keyboardType: TextInputType.number,
              validator: (String? value) =>
                  Validators.optionalPositiveNumber(value, l10n),
            ),
          ),
        ],
      ),
    );

    final Widget customerCard = AppSectionCard(
      title: l10n.get('booking.customer'),
      child: Column(
        children: <Widget>[
          _TwoColumn(
            left: AppTextField(
              controller: _name,
              label: l10n.get('booking.fullName'),
              prefixIcon: Icons.person_outline_rounded,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.name(value, l10n),
            ),
            right: AppTextField(
              controller: _mobile,
              label: l10n.get('booking.mobile'),
              prefixIcon: Icons.phone_outlined,
              isRequired: true,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.mobile(value, l10n),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _email,
            label: l10n.get('booking.email'),
            prefixIcon: Icons.mail_outline_rounded,
            isRequired: true,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (String? value) => Validators.email(value, l10n),
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _address,
            label: l10n.get('booking.address'),
            prefixIcon: Icons.home_outlined,
            isRequired: true,
            maxLines: 2,
            validator: (String? value) => Validators.requiredField(
              value,
              l10n,
              message: l10n.get('booking.validation.address'),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _TwoColumn(
            left: AppTextField(
              controller: _city,
              label: l10n.get('booking.city'),
              prefixIcon: Icons.location_city_outlined,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('booking.validation.city'),
              ),
            ),
            right: AppTextField(
              controller: _state,
              label: l10n.get('booking.state'),
              prefixIcon: Icons.map_outlined,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('booking.validation.state'),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: 280,
            child: AppTextField(
              controller: _pincode,
              label: l10n.get('booking.pincode'),
              prefixIcon: Icons.pin_outlined,
              isRequired: true,
              keyboardType: TextInputType.number,
              validator: (String? value) => Validators.pincode(value, l10n),
            ),
          ),
        ],
      ),
    );

    final Widget summary = AppSectionCard(
      title: l10n.get('booking.review'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (car != null) ...<Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.directions_car_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.get(car.nameKey),
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                Text(
                  l10n.get(
                    'cars.details.priceValue',
                    params: <String, String>{
                      'price': '${car.demoPricePerDay}',
                    },
                  ),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
          ],
          Text(
            l10n.get('booking.previewNotice'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.55,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.get('booking.review'),
            icon: Icons.fact_check_outlined,
            expand: true,
            onPressed: _review,
          ),
        ],
      ),
    );

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppPageHeader(
              eyebrow: l10n.get('common.bookings'),
              title: l10n.get('booking.title'),
              subtitle: l10n.get('booking.subtitle'),
              onBack: () => context.go(AppRoutes.cars),
              backLabel: l10n.get('common.back'),
            ),
            const SizedBox(height: AppSpacing.md),
            DemoNotice(message: l10n.get('common.previewNotice'), dense: true),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                if (constraints.maxWidth < 960) {
                  return Column(
                    children: <Widget>[
                      tripCard,
                      const SizedBox(height: AppSpacing.md),
                      customerCard,
                      const SizedBox(height: AppSpacing.md),
                      summary,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      flex: 7,
                      child: Column(
                        children: <Widget>[
                          tripCard,
                          const SizedBox(height: AppSpacing.md),
                          customerCard,
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(flex: 3, child: summary),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }
}

class _TwoColumn extends StatelessWidget {
  const _TwoColumn({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth < 600) {
          return Column(
            children: <Widget>[
              left,
              const SizedBox(height: AppSpacing.md),
              right,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(child: left),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: right),
          ],
        );
      },
    );
  }
}
