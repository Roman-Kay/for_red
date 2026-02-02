import 'package:auto_route/auto_route.dart';
import 'package:bf_azim/models/models.dart';
import 'package:bf_azim/ui/screens/auth/auth_code_screen.dart';
import 'package:bf_azim/ui/screens/auth/auth_phone_screen.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_info_screen.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_info_by_id_screen.dart';
import 'package:bf_azim/ui/screens/fundraising/fundraising_list_screen.dart';
import 'package:bf_azim/ui/screens/help/help_main_screen.dart';
import 'package:bf_azim/ui/screens/help/help_success_screen.dart';
import 'package:bf_azim/ui/screens/payment/payment_card_screen.dart';
import 'package:bf_azim/ui/screens/payment/payment_subscribe_screen.dart';
import 'package:bf_azim/ui/screens/payment/payment_subscribe_success_screen.dart';
import 'package:bf_azim/ui/screens/payment/payment_success_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_achievement_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_donations_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_faq_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_main_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_notification_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_partners_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_programs_screen.dart';
import 'package:bf_azim/ui/screens/profile/profile_settings_screen.dart';
import 'package:bf_azim/ui/widgets/bars/navigation_bar.dart';
import 'package:flutter/material.dart';
part 'router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => <AutoRoute>[
    AutoRoute(
      page: CustomBottomBarRoute.page,
      path: '/',
      children: [
        AutoRoute(page: FundraisingListRoute.page, path: 'fundraising_list_route', maintainState: false),
        AutoRoute(page: HelpMainRoute.page, path: 'help_main_route'),
        AutoRoute(page: ProfileMainRoute.page, path: 'profile_main_route', maintainState: false),
      ],
    ),
    AutoRoute(page: FundraisingInfoRoute.page, path: '/fundraising_info_screen'),
    AutoRoute(page: FundraisingInfoByIdRoute.page, path: '/fundraising/:id'),
    AutoRoute(page: AuthCodeRoute.page, path: '/auth_code_screen'),
    AutoRoute(page: AuthPhoneRoute.page, path: '/auth_phone_screen'),
    AutoRoute(page: PaymentCardRoute.page, path: '/payment_card_screen'),
    AutoRoute(page: PaymentSubscribeRoute.page, path: '/payment_subscribe_screen'),
    AutoRoute(page: PaymentSubscribeSuccessRoute.page, path: '/payment_subscribe_success_screen'),
    AutoRoute(page: PaymentSuccessRoute.page, path: '/payment_success_screen'),
    AutoRoute(page: ProfileAchievementRoute.page, path: '/profile_achievement_screen'),
    AutoRoute(page: ProfilePartnersRoute.page, path: '/profile_partners_screen'),
    AutoRoute(page: ProfileProgramsRoute.page, path: '/profile_programs_screen'),
    AutoRoute(page: ProfileSettingsRoute.page, path: '/profile_settings_screen'),
    AutoRoute(page: ProfileFaqRoute.page, path: '/profile_faq_screen'),
    AutoRoute(page: ProfileNotificationRoute.page, path: '/profile_notification_screen'),
    AutoRoute(page: ProfileDonationsRoute.page, path: '/profile_donations_screen'),
    AutoRoute(page: HelpSuccessRoute.page, path: '/help_success_screen'),
  ];
}
