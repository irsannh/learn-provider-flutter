import 'package:flutter/widgets.dart';
import 'package:provider_example/services/academic_service.dart';

class AcademicProvider extends ChangeNotifier {
  Map<String, dynamic>? academic;
  bool refreshing = false;

  Future<void> fetchAcademic({ bool forceRefresh = false }) async {
    if (forceRefresh) {
      refreshing = true;
      notifyListeners();
    }

    academic = await AcademicService.getAcademicDetails(
      forceRefresh: forceRefresh
    );

    if (forceRefresh) {
      refreshing = false;
      notifyListeners();
    }
  }
}