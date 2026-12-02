
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ArticleScreen extends StatefulWidget {
  final String title;
  final String location;

  const ArticleScreen({
    super.key,
    required this.title,
    required this.location,
  });

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  bool liked = false;
  final TextEditingController commentController =
      TextEditingController();

  void showCommentBox() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('మీ కామెంట్ రాయండి'),
        content: TextField(
          controller: commentController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'మీ అభిప్రాయం...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('రద్దు'),
          ),
          ElevatedButton(
            onPressed: () {
              if (commentController.text.trim().isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('Google Login తర్వాత కామెంట్ పోస్ట్ చేయవచ్చు'),
                  ),
                );
                commentController.clear();
              }
            },
            child: const Text('సమర్పించు'),
          ),
        ],
      ),
    );
  }

  void shareNews() {
    Clipboard.setData(
      ClipboardData(
        text: '${widget.title}\n${widget.location}\nN6 TELUGU TV',
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('వార్త వివరాలు కాపీ అయ్యాయి')),
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('N6 TELUGU TV'),
        actions: [
          IconButton(
            onPressed: shareNews,
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '📍 ${widget.location}',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 18),
          Container(
            height: 210,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE7F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.image_outlined,
              size: 72,
              color: Color(0xFF082B67),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'N6 TELUGU TV వార్తలు. పూర్తి వార్తా వివరాలు త్వరలో అందుబాటులో ఉంటాయి.',
            style: TextStyle(fontSize: 17, height: 1.65),
          ),
          const Divider(height: 28),
          Row(
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    liked = !liked;
                  });
                },
                icon: Icon(
                  liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                ),
                label: Text(liked ? 'Liked' : 'Like'),
              ),
              TextButton.icon(
                onPressed: showCommentBox,
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Comment'),
              ),
              TextButton.icon(
                onPressed: shareNews,
                icon: const Icon(Icons.share_outlined),
                label: const Text('Share'),
              ),
            ],
          ),
          const Text(
            'లైక్, కామెంట్ సేవలకు Google Login అవసరం.',
          ),
        ],
      ),
    );
  }
}
