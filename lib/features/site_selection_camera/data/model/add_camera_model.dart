class AddCameraModel {
  final String host;
  final int port;
  final String userName;
  final String rtspPath;
  final String password;
  final String cameraLocation;
  final bool enabled;

  AddCameraModel({
    required this.host,
    required this.port,
    required this.password,
    required this.rtspPath,
    required this.userName,
    required this.cameraLocation,
    required this.enabled
});

  Map<String, dynamic> toJson() {
    return {
      'host': host,
      'port': port,
      'passwordEnc': password,
      'rtspPath': rtspPath,
      'username': userName,
      'cameraLocation': cameraLocation,
      'enabled': enabled,
    };
  }
}