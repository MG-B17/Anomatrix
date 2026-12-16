# Anomatrix

Anomatrix is a Flutter app for monitoring live cameras and reviewing recorded video. Check camera status and alert totals across a site, or upload a clip to an AI service to flag unusual activity for review.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![State management](https://img.shields.io/badge/State-Cubit-155B8F)

[App tour](#app-tour) · [Screenshots](#screenshots) · [Getting started](#getting-started) · [Architecture](#architecture) · [Technology stack](#technology-stack)

| Live cameras | Anomatrix | Dashboard |
| :---: | :---: | :---: |
| ![Network camera](https://raw.githubusercontent.com/MG-B17/anomatrix/main/assets/images/onboarding-2.png) | ![Anomatrix shield](https://raw.githubusercontent.com/MG-B17/anomatrix/main/assets/images/onboarding-1.png) | ![Alert dashboard](https://raw.githubusercontent.com/MG-B17/anomatrix/main/assets/images/onboarding-3.png) |

## App tour

### Monitor cameras

- **Live Cameras** shows the feeds linked to your account. Tap a feed to view its location, camera type, and status.
- **Dashboard** shows total alerts, active cameras, and critical events, followed by the status of each camera.
- **Add Camera** lets you choose a site type and enter camera details manually.

### Analyze a recording

1. Open the side menu and select **Full Video Detection**.
2. Choose a recording from your device’s gallery. Play or pause the preview to confirm you selected the right clip.
3. Tap **Detect** to upload the recording to the analysis service.
4. Review the **Results** card for the status, activity type, and camera ID. Check the footage before drawing conclusions from the label.

> **Video privacy**
>
> Analysis sends the selected file to an external service. Use footage you have permission to share with that service.

### Manage your account

Register or sign in, update your profile, recover a forgotten password, and sign out. The app remembers whether you have completed onboarding and checks for a saved session when it starts.

## Screenshots

Select a screenshot to open the full-size image.

| Screen 01 | Screen 02 | Screen 03 | Screen 04 |
| :---: | :---: | :---: | :---: |
| [![Anomatrix screenshot 1][screen-1]][screen-1] | [![Anomatrix screenshot 2][screen-2]][screen-2] | [![Anomatrix screenshot 3][screen-3]][screen-3] | [![Anomatrix screenshot 4][screen-4]][screen-4] |

| Screen 05 | Screen 06 | Screen 07 |
| :---: | :---: | :---: |
| [![Anomatrix screenshot 5][screen-5]][screen-5] | [![Anomatrix screenshot 6][screen-6]][screen-6] | [![Anomatrix screenshot 7][screen-7]][screen-7] |

| Screen 08 | Screen 09 | Screen 10 |
| :---: | :---: | :---: |
| [![Anomatrix screenshot 8][screen-8]][screen-8] | [![Anomatrix screenshot 9][screen-9]][screen-9] | [![Anomatrix screenshot 10][screen-10]][screen-10] |

| Screen 11 | Screen 12 |
| :---: | :---: |
| [![Anomatrix screenshot 11][screen-11]][screen-11] | [![Anomatrix screenshot 12][screen-12]][screen-12] |

| Screen 13 | Screen 14 |
| :---: | :---: |
| [![Anomatrix screenshot 13][screen-13]][screen-13] | [![Anomatrix screenshot 14][screen-14]][screen-14] |

| Screen 15 | Screen 16 | Screen 17 |
| :---: | :---: | :---: |
| [![Anomatrix screenshot 15][screen-15]][screen-15] | [![Anomatrix screenshot 16][screen-16]][screen-16] | [![Anomatrix screenshot 17][screen-17]][screen-17] |

[screen-1]: https://github.com/user-attachments/assets/0d91cd99-b84b-426d-8fe9-bd1ec01a2e2c
[screen-2]: https://github.com/user-attachments/assets/ec3a22b7-fb80-44cb-a98f-662cdbdeef10
[screen-3]: https://github.com/user-attachments/assets/a18d6114-c885-4fe2-b18e-9531f2976fe9
[screen-4]: https://github.com/user-attachments/assets/ec603790-5902-476a-9e40-229d328b92ff
[screen-5]: https://github.com/user-attachments/assets/f1db6b8d-99ba-49eb-a410-48bfb7d72fb3
[screen-6]: https://github.com/user-attachments/assets/e1c7f9e3-f249-4163-9f6a-4da5ec60ec50
[screen-7]: https://github.com/user-attachments/assets/ead461bf-b0f3-4a2d-b22d-c5d8ddd51614
[screen-8]: https://github.com/user-attachments/assets/90551e61-90a6-4e11-8e2a-211237761afb
[screen-9]: https://github.com/user-attachments/assets/0d9df62d-aa2a-4c81-acc2-cc6497e5cfc5
[screen-10]: https://github.com/user-attachments/assets/0ec68d43-6276-4837-a0ff-78d1ba0c28b6
[screen-11]: https://github.com/user-attachments/assets/ec0e8b19-0e81-466f-9d18-30294b11c0b2
[screen-12]: https://github.com/user-attachments/assets/920f24dd-3ada-4820-9192-1ff8235e5613
[screen-13]: https://github.com/user-attachments/assets/da04531d-f84b-4c89-bc30-9a2e0e0753e7
[screen-14]: https://github.com/user-attachments/assets/e2d3e709-6765-4951-9802-55dd76150adc
[screen-15]: https://github.com/user-attachments/assets/7b7abfd3-e45f-4674-89c1-51e7c5a4a46e
[screen-16]: https://github.com/user-attachments/assets/1848f84d-951e-47e0-bcb5-31c5c859c2cd
[screen-17]: https://github.com/user-attachments/assets/395fd03f-0961-4a4a-839f-0aaf36f3bc77

## Getting started

This repository contains the **Flutter client**. The account and camera API and the video analysis service run separately. You need access to both services to try every feature.

### 1. Set up Flutter

Use Flutter 3.29.0 or later with Dart 3.7.0 or later in the 3.x series. The [package manifest](https://github.com/MG-B17/anomatrix/blob/main/pubspec.yaml) and [lockfile](https://github.com/MG-B17/anomatrix/blob/main/pubspec.lock) specify the SDK requirements. Connect a mobile device or start an emulator with a sample video in its gallery.

```bash
git clone https://github.com/MG-B17/anomatrix.git
cd anomatrix
flutter doctor
flutter pub get
```

### 2. Configure the services

Check both base URLs before signing in or uploading a recording. The app initializes two separate Dio clients in [main.dart](https://github.com/MG-B17/anomatrix/blob/main/lib/main.dart).

| Service | Configuration | Used for |
| --- | --- | --- |
| Application API | `ApiEndPoint.baseUrl` in [api_end_ponit.dart](https://github.com/MG-B17/anomatrix/blob/main/lib/core/helper/dio_helper/api_end_ponit.dart) | Authentication, profiles, sites, camera feeds, and dashboard data |
| Video analysis | `BaseOptions.baseUrl` in [upload_video_remote_data.dart](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/data/remote_data/upload_video_remote_data.dart) | Submitting a recording and receiving the analysis result |

For your own deployment, replace the static upload authorization header with authentication issued by your backend. Keep long-lived service credentials out of the Flutter client.

### 3. Launch the app

```bash
flutter devices
flutter run
```

If you have multiple devices connected, use `flutter run -d DEVICE_ID`. Sign in with an account for the configured API. To try the video workflow independently of a live feed, select a sample clip in **Full Video Detection**.

## Architecture

Anomatrix organizes code by [feature](https://github.com/MG-B17/anomatrix/tree/main/lib/features). The camera, dashboard, and video modules use Clean Architecture to separate Flutter screens, application logic, and API calls. [GetIt](https://github.com/MG-B17/anomatrix/blob/main/lib/core/di/di.dart) connects Cubits to use cases and repositories.

### How a recording becomes a result

| Layer | Responsibility |
| --- | --- |
| Presentation | [VideoDetectionCubit](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/presentation/controller/cubit.dart) manages video selection, preview playback, loading, and the final success or error state. |
| Domain | [AiVideoDetectionUseCase](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/domain/usecase/ai_video_detection_use_case.dart) requests analysis through the [repository interface](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/domain/repo/video_detection_repo.dart). |
| Data | The [repository implementation](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/data/repo_impl/video_detection_repo_impl.dart) delegates the upload to a remote data source. The [response model](https://github.com/MG-B17/anomatrix/blob/main/lib/features/full_video_detection/data/model/video_detection_response_model.dart) reads the result from the API response. |

The external service runs the AI model. The Flutter client handles playback, file transfer, and result display. The dashboard shows alert counts supplied by the application API. Push notification delivery is not implemented in this client.

## Technology stack

| Area | Tools |
| --- | --- |
| Mobile UI | Flutter, Dart, `flutter_screenutil`, Lottie |
| State management | Cubit with `flutter_bloc` |
| Networking | Dio, `internet_connection_checker_plus` |
| Video selection and playback | `image_picker`, `video_player` |
| Dependency injection | `get_it` |
| Local preferences | `shared_preferences` |
| Error handling and value equality | `dartz`, `equatable` |
