class AppRoutes {
  static const onboarding1 = _Route(name: 'onboarding1', path: '/onboarding1');
  static const onboarding2 = _Route(name: 'onboarding2', path: '/onboarding2');
  static const onboarding3 = _Route(name: 'onboarding3', path: '/onboarding3');
  static const home = _Route(name: 'home', path: '/home');
  static const settings = _Route(name: 'settings', path: '/settings');
// Add more as needed...
}

class _Route {
  final String name;
  final String path;

  const _Route({required this.name, required this.path});
}
