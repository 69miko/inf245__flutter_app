import 'package:material_ui/material_ui.dart';
import '../constants.dart';
import '../models/post.dart';

class DetailScreen extends StatefulWidget {
  final Post post;

  const DetailScreen({
    super.key,
    required this.post,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;

  @override
  void initState() {
    super.initState();
    likes = widget.post.likes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fbBackground,
      appBar: AppBar(
        backgroundColor: fbWhite,
        title: const Text(
          'Post Details',
          style: TextStyle(
            color: fbPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.post.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: fbText,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.post.date,
              style: const TextStyle(color: fbLightText),
            ),
            const SizedBox(height: 20),
            Text(
              widget.post.description,
              style: const TextStyle(
                fontSize: 16,
                color: fbText,
              ),
            ),
            const SizedBox(height: 20),

            if (widget.post.hasImage && widget.post.image != null)
              Image.asset(
                widget.post.image!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image, size: 50);
                },
              ),

            const SizedBox(height: 20),

            Text(
              '$likes appreciations',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: fbText,
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  likes++;
                });
              },
              icon: const Icon(Icons.favorite),
              label: const Text('Like'),
              style: ElevatedButton.styleFrom(
                backgroundColor: fbPrimary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}