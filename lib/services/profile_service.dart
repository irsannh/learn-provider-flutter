class ProfileService {
  static Future<Map<String, String>> getUserProfile({ bool forceRefresh = false }) async {
    if (forceRefresh) {
      await Future.delayed(Duration(seconds: 5));
    }

    final profile = {
      'name': 'Irsan Nur Hidayat',
      'nim': '20190801171'
    };

    return profile;
  }
}