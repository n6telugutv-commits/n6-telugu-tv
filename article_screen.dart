import 'package:flutter/material.dart';

class ArticleScreen extends StatelessWidget {
  final String title;
  final String location;
  const ArticleScreen({super.key, required this.title, required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('N6 TELUGU TV'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.share))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text('📍 $location   •   ప్రచురణ సమయం వివరాలు ఇక్కడ కనిపిస్తాయి',
              style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 14),
          Container(
            height: 210,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE7F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.image_outlined, size: 72, color: Color(0xFF082B67)),
          ),
          const SizedBox(height: 16),
          const Text(
            'ఇక్కడ పూర్తి వార్తా కథనం కనిపిస్తుంది. ప్రచురించే ముందు వార్తా వివరాలు, తేదీ, ప్రాంతం, ఫొటోలు మరియు వాస్తవాలను అడ్మిన్ పరిశీలిస్తారు.',
            style: TextStyle(fontSize: 17, height: 1.65),
          ),
          const Divider(height: 28),
          Row(
            children: [
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.thumb_up_alt_outlined), label: const Text('లైక్')),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.comment_outlined), label: const Text('కామెంట్')),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.share_outlined), label: const Text('షేర్')),
            ],
          ),
          const Text('లైక్, కామెంట్ కోసం Google Login అవసరం.'),
        ],
      ),
    );
  }
}
