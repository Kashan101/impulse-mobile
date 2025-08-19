import 'package:flutter/material.dart';
import 'package:impulse_mind/service/session_tracking_service.dart';

class ScreenTrackingObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name;
    if (screenName != null) {
      SessionTrackingService().startScreen(screenName);
      print("🟢 Navigated to $screenName");
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name;
    if (screenName != null) {
      SessionTrackingService().endScreen(screenName);
      print("🟥 Exited from $screenName");
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name;
    if (screenName != null) {
      SessionTrackingService().endScreen(screenName);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final oldName = oldRoute?.settings.name;
    final newName = newRoute?.settings.name;
    if (oldName != null) {
      SessionTrackingService().endScreen(oldName);
    }
    if (newName != null) {
      SessionTrackingService().startScreen(newName);
    }
  }
}
