import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../models/post.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    String initials = widget.post.name
        .split(' ')
        .map((name) => name[0])
        .take(2)
        .join();

   return GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(post: widget.post),
      ),
    );
  },
  child: Container(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // User information
            Row(
              children: [
               CircleAvatar(
  radius: 22,
  backgroundColor: fbSecondary,
  child: widget.post.avatarImage == null
      ? Text(
          initials,
          style: const TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        )
      : ClipOval(
          child: Image.asset(
            widget.post.avatarImage!,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Text(
                initials,
                style: const TextStyle(
                  color: fbPrimary,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.post.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: fbText,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.post.date,
                        style: const TextStyle(
                          fontSize: 12,
                          color: fbLightText,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.more_horiz,
                  color: fbLightText,
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Post description
            Text(
              widget.post.description,
              style: const TextStyle(
                fontSize: 14,
                color: fbText,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 15),
            // Post image placeholder
if (widget.post.hasImage) ...[
  Container(
    width: double.infinity,
    height: 180,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: fbSecondary,
      borderRadius: BorderRadius.circular(14),
    ),
    child: widget.post.image == null
        ? const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.image_outlined,
                size: 50,
                color: fbPrimary,
              ),
              SizedBox(height: 8),
              Text(
                'Photo preview',
                style: TextStyle(
                  color: fbLightText,
                  fontSize: 13,
                ),
              ),
            ],
          )
        
        : Image.asset(
    widget.post.image!,
    width: double.infinity,
    height: 180,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: 50,
          color: fbPrimary,
        ),
      );
    },
  ),

  ),
  const SizedBox(height: 15),
],

            // Like count
            Row(
              children: [
                const Icon(
                  Icons.favorite,
                  color: fbPrimary,
                  size: 17,
                ),
                const SizedBox(width: 5),
                Text(
                  '${widget.post.likes + (isLiked ? 1 : 0)} appreciations',
                  style: const TextStyle(
                    color: fbLightText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const Divider(height: 25),

            // Post interaction buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                  icon: Icon(
                    isLiked
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: isLiked ? Colors.red : fbLightText,
                    size: 19,
                  ),
                  label: Text(
                    isLiked ? 'Appreciated' : 'Appreciate',
                    style: const TextStyle(
                      color: fbLightText,
                      fontSize: 12,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    color: fbLightText,
                    size: 19,
                  ),
                  label: const Text(
                    'Reply',
                    style: TextStyle(
                      color: fbLightText,
                      fontSize: 12,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                    color: fbLightText,
                    size: 19,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ), // Container
   ); // GestureDetector
  }
}