import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../models/post.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Post> posts = const [
    Post(
  name: 'Steve Rogers',
  date: '2 hours ago',
  description: 'I can do this all day! #AvengersAssemble',
  avatarImage: 'assets/avatars/steve_rogers.jpeg',
  likes: 120,
),
    
    Post(
  name: 'Tony Stark',
  date: 'November 26, 2026',
  description: 'Just another day being Iron Man.',
  likes: 3000,
  image: 'assets/images/tony_stark.jpeg',
  avatarImage: 'assets/avatars/tony_avatar.jpg',
  hasImage: true,
),

    Post(
      name: 'Peter Parker',
      date: 'November 25, 2026',
      description: 'Friendly neighborhood Spider-Man checking in!',
      likes: 250,
    ),
    Post(
      name: 'Natasha Romanoff',
      date: 'November 24, 2026',
      description: 'Stay focused. Stay ready.',
      likes: 450,
    ),
    Post(
      name: 'Bruce Banner',
      date: 'November 23, 2026',
      description: 'Trying to have a peaceful day.',
      likes: 180,
    ),
    Post(
      name: 'Clint Barton',
      date: 'November 22, 2026',
      description: 'A quiet day with the family.',
      likes: 90,
    ),
    
    Post(
  name: 'Thor Odinson',
  date: 'November 21, 2026',
  description: 'Greetings from Asgard!',
  likes: 800,
  image: 'assets/images/thor.jpg',
  avatarImage: 'assets/avatars/thor_avatar.jpg',
  hasImage: true,
),
    
    Post(
      name: 'Wanda Maximoff',
      date: 'November 20, 2026',
      description: 'A little peace is all I need.',
      likes: 620,
    ),
    Post(
      name: 'Sam Wilson',
      date: 'November 19, 2026',
      description: 'Ready for another mission.',
      likes: 320,
    ),
    Post(
      name: 'Stephen Strange',
      date: 'November 18, 2026',
      description: 'There is always another possibility.',
      likes: 510,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbBackground,
      appBar: AppBar(
        backgroundColor: fbWhite,
        title: const Text(
          'Connect',
          style: TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return PostCard(post: posts[index]);
        },
      ),
    );
  }
}