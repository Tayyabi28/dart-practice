void main() {
  // 1. Application Configuration
  const String appName = "FitPro";
  const String appEnvironment = "Development";
  final String appVersion = "1.0.0";

  // 2. User Information
  String userName = "Tayyab";
  int userAge = 23;
  String userEmail = "tayyab@gmail.com";
  double accountBalance = 15000.50;
  bool isVerified = true;

  // 3. User Preferences
  String selectedLanguage = "English";
  bool notificationsEnabled = true;

  final List<String> enrolledCourses = ["Flutter", "Dart", "Firebase"];

  // 4. Account Statistics
  int completedProjects = 5;
  int pendingProjects = 3;

  double completionRate =
      completedProjects / (completedProjects + pendingProjects) * 100;

  // 5. Nullable Data
  String? profileImage;

  // 6. Update User Information
  userName = "Tayyab Habib";
  notificationsEnabled = false;

  // 7. Display Application Information
  print("========== APPLICATION INFO ==========");
  print("App: $appName");
  print("Version: $appVersion");
  print("Environment: $appEnvironment");

  print("\n========== USER PROFILE ==========");
  print("Name: $userName");
  print("Age: $userAge");
  print("Email: $userEmail");
  print("Balance: $accountBalance");
  print("Verified: $isVerified");
  print("Profile Image: ${profileImage ?? 'Not uploaded'}");

  print("\n========== USER PREFERENCES ==========");
  print("Language: $selectedLanguage");
  print("Notifications: $notificationsEnabled");
  print("Courses: $enrolledCourses");

  print("\n========== PROJECT STATISTICS ==========");
  print("Completed: $completedProjects");
  print("Pending: $pendingProjects");
  print("Completion: ${completionRate.toStringAsFixed(2)}%");
}
