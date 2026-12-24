class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String categories = '/categories';
  static const String services = '/services';
  static const String serviceDetail = 'detail'; // /services/:serviceId
  static const String serviceChecklist = 'checklist'; // /services/:serviceId/checklist
  static const String quiz = '/quiz';
  static const String applications = '/applications';
  static const String applicationDetail = 'record'; // /applications/:recordId
  static const String profile = '/profile';
  static const String helpSupport = 'help'; // /profile/help

  static String serviceDetailPath(String serviceId) => '/services/$serviceId';
  static String serviceChecklistPath(String serviceId) =>
      '/services/$serviceId/checklist';
  static String applicationDetailPath(String recordId) =>
      '/applications/$recordId';
  static String helpSupportPath() => '/profile/help';
}
