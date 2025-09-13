class ApiEndPoint {

  static const String baseUrl ="https://drifters.runasp.net";

  static const String register = "/api/Account/Register";

  static const String login ="/api/Account/Login";

  static const String logOut ="/api/Account/Logout";

  static const String confirmEmail ="/api/Account/ConfirmEmail";

  static const String resetPassword ="/api/Account/ResetPassword";

  static const String resetPasswordConfirm ="/api/Account/ResetPasswordConfirm";

  static const String getProfile ="/api/User/Profile";

  static const String updateProfile ="/api/User/profile";

  static const String changePassword ="/api/User/ChangePassword";

  static const String  dashboard="/api/Dashboard";

  static const String getCameraDetails="/api/Cameras";

  static const String siteSelection ="/api/Onboarding/SiteSelection";

  static const String addCamera="/api/Cameras";

  static const String liveCamera ="/api/Home/rtsp";
}
