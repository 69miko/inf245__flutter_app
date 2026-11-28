# Connect

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
## Laboratory Discussion

### 1. How did you manage the posts and notifications efficiently?

We organized the posts and notifications using separate Dart model classes. The Post model stores information such as the user's name, date, description, likes, and image availability. Meanwhile, the AppNotification model stores the user's name, notification message, time, and read status.

We used ListView.builder to display the posts and notifications. This made the code more organized and allowed us to display multiple items without manually creating individual widgets for each entry. We also created separate card widgets for posts and notifications to make the code easier to manage.

### 2. How did you accomplish the enhancements? What challenges did you encounter, and how did you address them?

We enhanced the application by adding ten sample social media posts and twenty notifications. We also created a notification screen, added a Bottom Navigation Bar for navigating between Home, Notifications, and Profile, and customized the application name to Connect.

We also updated the AppBar titles and created our own color palette using deep plum, mauve, and light blush colors. Some posts were assigned image placeholders, while others remained text-only to provide different post layouts.

One of the challenges we encountered was resolving errors involving the Post class and its imports. We addressed this by checking the file structure and correcting the code in the model files. We also encountered difficulties when testing the application, but we were able to identify and fix the issues through the VS Code Problems panel and Flutter hot restart.

Overall, this activity helped us understand how to organize Flutter applications using models, reusable widgets, and separate screens. It also allowed us to practice implementing navigation, displaying dynamic lists, and customizing the application's appearance.