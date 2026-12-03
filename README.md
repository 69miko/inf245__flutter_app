# Connect – Flutter Social Media Application

Connect is a Flutter-based social media application developed as part of a laboratory activity. It demonstrates the use of Flutter widgets, reusable components, screen navigation, and organized project structures.

## Features

- Home Screen displaying social media posts.
- Notification Screen displaying user notifications.
- Profile Screen with customized user information.
- Bottom Navigation Bar for navigating between screens.
- Reusable widgets for posts, notifications, and buttons.
- Interactive Follow and Appreciate buttons.
- About section displaying user information.
- Photos section displaying images using GridView.

## Profile Screen Enhancements

The Profile Screen was developed using Flutter widgets and reusable components.

### Enhancement 1: Customize Profile Name

The default profile name was customized to **Zed Monterubio**. The profile also displays the description:

We organized the posts and notifications using separate Dart model classes. The Post model stores information such as the user's name, date, description, likes, post image path, profile avatar image path, and whether the post contains an image. Meanwhile, the AppNotification model stores the user's name, notification message, time, and read status.
BSIT-MWA Student | Future Web and Mobile Developer.

### Enhancement 2: Customize Followers and Following

The profile displays the following information:

- Followers: 1.2K
- Following: 350

We also updated the AppBar titles and created our own color palette using deep plum, mauve, and light blush colors. We added actual post images using Flutter's Image widget and customized profile avatars using CircleAvatar. We used TextButton.icon for the Like and Reply buttons and IconButton for the Share button to maintain a consistent and organized interface.
### Enhancement 3: Reuse PostCard Widget

The existing PostCard widget was reused in the Profile Screen to display the user's posts. This avoids duplicating code and maintains consistency between the Home and Profile Screens.

Overall, this activity helped us understand how to organize Flutter applications using models, reusable widgets, and separate screens. It also allowed us to practice implementing navigation, displaying dynamic lists, and customizing the application's appearance.

### 3. How did you integrate the Image widget into the newsfeed card and make it dynamic depending on whether a post has an image or not?

We integrated Flutter's Image widget into our post card to display images in selected social media posts. In our project, we used the Image.asset() widget in the post_card.dart file to load images stored locally in the assets/images/ folder. We also registered the images folder in pubspec.yaml so Flutter could access the image files.

To make the image display dynamic, we added an optional image property and a hasImage boolean property to our Post model. In home_screen.dart, we assigned image paths to posts that contain pictures and set hasImage to true. Posts without images use the default false value, allowing them to display only their text and other post details without an empty image area.

We also used BoxFit.cover to properly fit the images within the post card and errorBuilder to display a fallback icon if an image cannot be loaded. This made the newsfeed more flexible because each post can have its own content, whether it includes an image or not.

Additionally, we implemented profile avatars using CircleAvatar, ClipOval, and Image.asset(). We added an initials fallback for users without an assigned profile picture or when an avatar image cannot be loaded.
### Enhancement 4: Create an About Tab

An About tab was added to display the user's information, including:

- Education
- Location
- Interests

### Enhancement 5: Display Photos Using GridView

A Photos tab was implemented using GridView.builder to display images in a three-column grid layout.

## Reusable Widgets

### CustomButton

A reusable button component used for the Follow and Message buttons. It supports outlined and filled button styles and accepts customizable colors, labels, and onPressed functions.

### CustomInfo

The former NotificationCard widget was renamed to CustomInfo. It displays notification information, including the sender's name, message, time, and read status.

### PostCard

A reusable widget responsible for displaying social media posts, including user information, descriptions, images, appreciations, and interaction buttons.

## Project Structure

```text
lib/
│
├── models/
│   ├── notification.dart
│   └── post.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── notification_screen.dart
│   └── profile_screen.dart
│
├── widgets/
│   ├──
