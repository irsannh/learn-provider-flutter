class AcademicService {
  static Future<Map<String, dynamic>> getAcademicDetails({ bool forceRefresh = false }) async {
    if (forceRefresh) {
      await Future.delayed(Duration(seconds: 5));
    }

    final details = {
      'program': 'Teknik Informatika',
      'semester': 8,
      'status': 'belum lulus'
    };

    return details;
  }
}