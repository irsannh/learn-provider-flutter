import 'package:flutter/material.dart';
import 'package:provider_example/services/profile_service.dart';

class ProfileProvider extends ChangeNotifier {
  Map<String, String>? profile;
  bool refreshing = false;

  Future<void> fetchProfile({ bool forceRefresh = false }) async {
    if (forceRefresh) {
      refreshing = true;
      notifyListeners();
    }

    profile = await ProfileService.getUserProfile(forceRefresh: forceRefresh);

    if (forceRefresh) {
      refreshing = false;
      notifyListeners();
    }
  }
}