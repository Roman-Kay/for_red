// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [AuthCodeScreen]
class AuthCodeRoute extends PageRouteInfo<AuthCodeRouteArgs> {
  AuthCodeRoute({
    Key? key,
    required String phone,
    List<PageRouteInfo>? children,
  }) : super(
         AuthCodeRoute.name,
         args: AuthCodeRouteArgs(key: key, phone: phone),
         initialChildren: children,
       );

  static const String name = 'AuthCodeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AuthCodeRouteArgs>();
      return AuthCodeScreen(key: args.key, phone: args.phone);
    },
  );
}

class AuthCodeRouteArgs {
  const AuthCodeRouteArgs({this.key, required this.phone});

  final Key? key;

  final String phone;

  @override
  String toString() {
    return 'AuthCodeRouteArgs{key: $key, phone: $phone}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthCodeRouteArgs) return false;
    return key == other.key && phone == other.phone;
  }

  @override
  int get hashCode => key.hashCode ^ phone.hashCode;
}

/// generated route for
/// [AuthPhoneScreen]
class AuthPhoneRoute extends PageRouteInfo<AuthPhoneRouteArgs> {
  AuthPhoneRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        AuthPhoneRoute.name,
        args: AuthPhoneRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'AuthPhoneRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AuthPhoneRouteArgs>(
        orElse: () => const AuthPhoneRouteArgs(),
      );
      return AuthPhoneScreen(key: args.key);
    },
  );
}

class AuthPhoneRouteArgs {
  const AuthPhoneRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'AuthPhoneRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AuthPhoneRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [CustomBottomBarPage]
class CustomBottomBarRoute extends PageRouteInfo<void> {
  const CustomBottomBarRoute({List<PageRouteInfo>? children})
    : super(CustomBottomBarRoute.name, initialChildren: children);

  static const String name = 'CustomBottomBarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CustomBottomBarPage();
    },
  );
}

/// generated route for
/// [FundraisingInfoByIdScreen]
class FundraisingInfoByIdRoute
    extends PageRouteInfo<FundraisingInfoByIdRouteArgs> {
  FundraisingInfoByIdRoute({
    Key? key,
    required int id,
    List<PageRouteInfo>? children,
  }) : super(
         FundraisingInfoByIdRoute.name,
         args: FundraisingInfoByIdRouteArgs(key: key, id: id),
         rawPathParams: {'id': id},
         initialChildren: children,
       );

  static const String name = 'FundraisingInfoByIdRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<FundraisingInfoByIdRouteArgs>(
        orElse: () => FundraisingInfoByIdRouteArgs(id: pathParams.getInt('id')),
      );
      return FundraisingInfoByIdScreen(key: args.key, id: args.id);
    },
  );
}

class FundraisingInfoByIdRouteArgs {
  const FundraisingInfoByIdRouteArgs({this.key, required this.id});

  final Key? key;

  final int id;

  @override
  String toString() {
    return 'FundraisingInfoByIdRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FundraisingInfoByIdRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [FundraisingInfoScreen]
class FundraisingInfoRoute extends PageRouteInfo<FundraisingInfoRouteArgs> {
  FundraisingInfoRoute({
    Key? key,
    required FundraisingItem fundraisingItem,
    required bool active,
    List<PageRouteInfo>? children,
  }) : super(
         FundraisingInfoRoute.name,
         args: FundraisingInfoRouteArgs(
           key: key,
           fundraisingItem: fundraisingItem,
           active: active,
         ),
         initialChildren: children,
       );

  static const String name = 'FundraisingInfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FundraisingInfoRouteArgs>();
      return FundraisingInfoScreen(
        key: args.key,
        fundraisingItem: args.fundraisingItem,
        active: args.active,
      );
    },
  );
}

class FundraisingInfoRouteArgs {
  const FundraisingInfoRouteArgs({
    this.key,
    required this.fundraisingItem,
    required this.active,
  });

  final Key? key;

  final FundraisingItem fundraisingItem;

  final bool active;

  @override
  String toString() {
    return 'FundraisingInfoRouteArgs{key: $key, fundraisingItem: $fundraisingItem, active: $active}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FundraisingInfoRouteArgs) return false;
    return key == other.key &&
        fundraisingItem == other.fundraisingItem &&
        active == other.active;
  }

  @override
  int get hashCode => key.hashCode ^ fundraisingItem.hashCode ^ active.hashCode;
}

/// generated route for
/// [FundraisingListScreen]
class FundraisingListRoute extends PageRouteInfo<FundraisingListRouteArgs> {
  FundraisingListRoute({
    Key? key,
    required bool active,
    List<PageRouteInfo>? children,
  }) : super(
         FundraisingListRoute.name,
         args: FundraisingListRouteArgs(key: key, active: active),
         initialChildren: children,
       );

  static const String name = 'FundraisingListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FundraisingListRouteArgs>();
      return FundraisingListScreen(key: args.key, active: args.active);
    },
  );
}

class FundraisingListRouteArgs {
  const FundraisingListRouteArgs({this.key, required this.active});

  final Key? key;

  final bool active;

  @override
  String toString() {
    return 'FundraisingListRouteArgs{key: $key, active: $active}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FundraisingListRouteArgs) return false;
    return key == other.key && active == other.active;
  }

  @override
  int get hashCode => key.hashCode ^ active.hashCode;
}

/// generated route for
/// [HelpMainScreen]
class HelpMainRoute extends PageRouteInfo<void> {
  const HelpMainRoute({List<PageRouteInfo>? children})
    : super(HelpMainRoute.name, initialChildren: children);

  static const String name = 'HelpMainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HelpMainScreen();
    },
  );
}

/// generated route for
/// [HelpSuccessScreen]
class HelpSuccessRoute extends PageRouteInfo<void> {
  const HelpSuccessRoute({List<PageRouteInfo>? children})
    : super(HelpSuccessRoute.name, initialChildren: children);

  static const String name = 'HelpSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HelpSuccessScreen();
    },
  );
}

/// generated route for
/// [PaymentCardScreen]
class PaymentCardRoute extends PageRouteInfo<PaymentCardRouteArgs> {
  PaymentCardRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        PaymentCardRoute.name,
        args: PaymentCardRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'PaymentCardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentCardRouteArgs>(
        orElse: () => const PaymentCardRouteArgs(),
      );
      return PaymentCardScreen(key: args.key);
    },
  );
}

class PaymentCardRouteArgs {
  const PaymentCardRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'PaymentCardRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PaymentCardRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [PaymentSubscribeScreen]
class PaymentSubscribeRoute extends PageRouteInfo<void> {
  const PaymentSubscribeRoute({List<PageRouteInfo>? children})
    : super(PaymentSubscribeRoute.name, initialChildren: children);

  static const String name = 'PaymentSubscribeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentSubscribeScreen();
    },
  );
}

/// generated route for
/// [PaymentSubscribeSuccessScreen]
class PaymentSubscribeSuccessRoute extends PageRouteInfo<void> {
  const PaymentSubscribeSuccessRoute({List<PageRouteInfo>? children})
    : super(PaymentSubscribeSuccessRoute.name, initialChildren: children);

  static const String name = 'PaymentSubscribeSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentSubscribeSuccessScreen();
    },
  );
}

/// generated route for
/// [PaymentSuccessScreen]
class PaymentSuccessRoute extends PageRouteInfo<void> {
  const PaymentSuccessRoute({List<PageRouteInfo>? children})
    : super(PaymentSuccessRoute.name, initialChildren: children);

  static const String name = 'PaymentSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentSuccessScreen();
    },
  );
}

/// generated route for
/// [ProfileAchievementScreen]
class ProfileAchievementRoute extends PageRouteInfo<void> {
  const ProfileAchievementRoute({List<PageRouteInfo>? children})
    : super(ProfileAchievementRoute.name, initialChildren: children);

  static const String name = 'ProfileAchievementRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileAchievementScreen();
    },
  );
}

/// generated route for
/// [ProfileDonationsScreen]
class ProfileDonationsRoute extends PageRouteInfo<void> {
  const ProfileDonationsRoute({List<PageRouteInfo>? children})
    : super(ProfileDonationsRoute.name, initialChildren: children);

  static const String name = 'ProfileDonationsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileDonationsScreen();
    },
  );
}

/// generated route for
/// [ProfileFaqScreen]
class ProfileFaqRoute extends PageRouteInfo<void> {
  const ProfileFaqRoute({List<PageRouteInfo>? children})
    : super(ProfileFaqRoute.name, initialChildren: children);

  static const String name = 'ProfileFaqRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileFaqScreen();
    },
  );
}

/// generated route for
/// [ProfileMainScreen]
class ProfileMainRoute extends PageRouteInfo<void> {
  const ProfileMainRoute({List<PageRouteInfo>? children})
    : super(ProfileMainRoute.name, initialChildren: children);

  static const String name = 'ProfileMainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileMainScreen();
    },
  );
}

/// generated route for
/// [ProfileNotificationScreen]
class ProfileNotificationRoute extends PageRouteInfo<void> {
  const ProfileNotificationRoute({List<PageRouteInfo>? children})
    : super(ProfileNotificationRoute.name, initialChildren: children);

  static const String name = 'ProfileNotificationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileNotificationScreen();
    },
  );
}

/// generated route for
/// [ProfilePartnersScreen]
class ProfilePartnersRoute extends PageRouteInfo<void> {
  const ProfilePartnersRoute({List<PageRouteInfo>? children})
    : super(ProfilePartnersRoute.name, initialChildren: children);

  static const String name = 'ProfilePartnersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePartnersScreen();
    },
  );
}

/// generated route for
/// [ProfileProgramsScreen]
class ProfileProgramsRoute extends PageRouteInfo<void> {
  const ProfileProgramsRoute({List<PageRouteInfo>? children})
    : super(ProfileProgramsRoute.name, initialChildren: children);

  static const String name = 'ProfileProgramsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileProgramsScreen();
    },
  );
}

/// generated route for
/// [ProfileSettingsScreen]
class ProfileSettingsRoute extends PageRouteInfo<void> {
  const ProfileSettingsRoute({List<PageRouteInfo>? children})
    : super(ProfileSettingsRoute.name, initialChildren: children);

  static const String name = 'ProfileSettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileSettingsScreen();
    },
  );
}
