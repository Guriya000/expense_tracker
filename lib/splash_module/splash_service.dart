class SplashService {
  Future<void> initializeApp() async {
    // Yahan app ke initial tasks karo
    // Example: DatabaseHelper.initDb(), load prefs, etc.
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
