import 'package:material_ui/material_ui.dart';

import '../core/constants/app_routes.dart';

/// The five SAFARGOO roles.
///
/// Phase 1 exposes dashboard previews only. This enum must never be treated as
/// an authorization mechanism.
enum UserRole { customer, carOwner, partner, admin, masterAdmin }

extension UserRoleX on UserRole {
  String get labelKey => switch (this) {
        UserRole.customer => 'role.customer',
        UserRole.carOwner => 'role.carOwner',
        UserRole.partner => 'role.partner',
        UserRole.admin => 'role.admin',
        UserRole.masterAdmin => 'role.masterAdmin',
      };

  String get descriptionKey => switch (this) {
        UserRole.customer => 'role.customerDesc',
        UserRole.carOwner => 'role.carOwnerDesc',
        UserRole.partner => 'role.partnerDesc',
        UserRole.admin => 'role.adminDesc',
        UserRole.masterAdmin => 'role.masterAdminDesc',
      };

  String get dashboardPath => switch (this) {
        UserRole.customer => AppRoutes.customerDashboard,
        UserRole.carOwner => AppRoutes.ownerDashboard,
        UserRole.partner => AppRoutes.partnerDashboard,
        UserRole.admin => AppRoutes.adminDashboard,
        UserRole.masterAdmin => AppRoutes.masterAdminDashboard,
      };

  IconData get icon => switch (this) {
        UserRole.customer => Icons.person_outline_rounded,
        UserRole.carOwner => Icons.directions_car_outlined,
        UserRole.partner => Icons.handshake_outlined,
        UserRole.admin => Icons.admin_panel_settings_outlined,
        UserRole.masterAdmin => Icons.shield_outlined,
      };

  /// Accent used to visually distinguish each role workspace.
  Color get accent => switch (this) {
        UserRole.customer => const Color(0xFF0D6B5C),
        UserRole.carOwner => const Color(0xFF2F6FA8),
        UserRole.partner => const Color(0xFF7A5AA6),
        UserRole.admin => const Color(0xFFB0853B),
        UserRole.masterAdmin => const Color(0xFF8C3B3B),
      };
}
