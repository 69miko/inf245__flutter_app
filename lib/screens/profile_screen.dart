import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/post.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;
  bool isFollowing = false;

  final List<Post> posts = const [
    Post(
      name: 'Zed Monterubio',
      date: '2 hours ago',
      description: 'Enjoying the little things in life! ❤️',
      likes: 120,
    ),
    Post(
      name: 'Zed Monterubio',
      date: 'Yesterday',
      description: 'Making memories and creating new experiences.',
      likes: 85,
      hasImage: true,
    ),
  ];

  final List<String> photos = [
    'https://picsum.photos/id/1011/300/300',
    'https://picsum.photos/id/1012/300/300',
    'https://picsum.photos/id/1015/300/300',
    'https://picsum.photos/id/1025/300/300',
    'https://picsum.photos/id/1035/300/300',
    'https://picsum.photos/id/1043/300/300',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbBackground,
      appBar: AppBar(
        backgroundColor: fbWhite,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Cover Photo
            Container(
              height: 170,
              width: double.infinity,
              color: fbSecondary,
              child: Image.network(
                'https://picsum.photos/id/1018/800/300',
                fit: BoxFit.cover,
              ),
            ),

            // Profile Information
            Container(
              color: fbWhite,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundColor: fbSecondary,
                    child: Icon(
                      Icons.person,
                      size: 55,
                      color: fbPrimary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Zed Monterubio',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: fbText,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'BSIT-MWA Student | Future Web and Mobile Developer 💻',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: fbLightText),
                  ),

                  const SizedBox(height: 18),

                  // Followers and Following
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStat('1.2K', 'Followers'),
                      const SizedBox(width: 35),
                      _buildStat('350', 'Following'),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Profile Buttons
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          buttonType: 'filled',
                          buttonName:
                              isFollowing ? 'Following' : 'Follow',
                          fontColor: Colors.white,
                          outlineColor: fbPrimary,
                          onPressed: () {
                            setState(() {
                              isFollowing = !isFollowing;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: fbPrimary,
                          outlineColor: fbPrimary,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Tabs
            Container(
              color: fbWhite,
              child: Row(
                children: [
                  _buildTab('Posts', 0),
                  _buildTab('About', 1),
                  _buildTab('Photos', 2),
                ],
              ),
            ),

            // Tab Content
            Container(
              color: fbBackground,
              padding: const EdgeInsets.all(10),
              child: selectedTab == 0
                  ? Column(
                      children: posts
                          .map((post) => PostCard(post: post))
                          .toList(),
                    )
                  : selectedTab == 1
                      ? _buildAbout()
                      : _buildPhotos(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: fbText,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: fbLightText,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String title, int index) {
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selectedTab == index
                    ? fbPrimary
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selectedTab == index
                  ? fbPrimary
                  : fbLightText,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAbout() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: fbWhite,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: fbText,
            ),
          ),
          SizedBox(height: 18),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.school, color: fbPrimary),
            title: Text('Education'),
            subtitle: Text('BSIT-MWA Student'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.location_on, color: fbPrimary),
            title: Text('Location'),
            subtitle: Text('Philippines'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.favorite, color: fbPrimary),
            title: Text('Interests'),
            subtitle: Text('Travel, Sports, and Learning'),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotos() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            photos[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: fbSecondary,
                child: const Icon(
                  Icons.image,
                  color: fbPrimary,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
