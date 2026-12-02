import 'package:flutter/material.dart';
import 'article_screen.dart';
import 'reporter_login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const categories = [
    'తాజా వార్తలు', 'తెలంగాణ', 'జిల్లా వార్తలు', 'రాజకీయాలు',
    'వ్యవసాయం', 'విద్య', 'ఆరోగ్యం', 'ప్రజా సమస్యలు', 'క్రైమ్', 'వీడియోలు'
  ];

  @override
  Widget build(BuildContext context) {
    final stories = [
      ('వనపర్తి జిల్లాలో రైతులకు సంబంధించిన తాజా సమాచారం', 'వనపర్తి', '10 నిమిషాల క్రితం'),
      ('తెలంగాణలో భారీ వర్షాలపై అధికారుల హెచ్చరిక', 'తెలంగాణ', '30 నిమిషాల క్రితం'),
      ('గ్రామీణ ప్రాంతాల్లో ప్రజా సమస్యలపై ప్రత్యేక కథనం', 'పెద్దమందడి', '1 గంట క్రితం'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/images/n6_telugu_tv_logo.png', height: 46, fit: BoxFit.contain),
        actions: [
          IconButton(
            tooltip: 'నోటిఫికేషన్లు',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF082B67)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/images/n6_telugu_tv_logo.png', height: 76, fit: BoxFit.contain),
                  const SizedBox(height: 8),
                  const Text('తెలంగాణ వార్తలు • ప్రజల గొంతుక',
                      style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            ListTile(leading: const Icon(Icons.home), title: const Text('హోమ్'), onTap: () => Navigator.pop(context)),
            ListTile(
              leading: const Icon(Icons.assignment_ind_outlined),
              title: const Text('రిపోర్టర్ లాగిన్'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReporterLoginScreen())),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) => Chip(
                label: Text(categories[i]),
                backgroundColor: i == 0 ? const Color(0xFF082B67) : Colors.white,
                labelStyle: TextStyle(color: i == 0 ? Colors.white : const Color(0xFF082B67)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.red.shade700, borderRadius: BorderRadius.circular(12)),
            child: const Text('బ్రేకింగ్ న్యూస్  •  తాజా వార్తల కోసం N6 TELUGU TVను అనుసరించండి',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          ...stories.map((s) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: Container(
                width: 104, height: 82,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE7F7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.newspaper, color: Color(0xFF082B67), size: 38),
              ),
              title: Text(s.$1, maxLines: 3, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text('📍 ${s.$2}   •   ${s.$3}'),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.red),
              onTap: () => Navigator.push(context, MaterialPageRoute(
                builder: (_) => ArticleScreen(title: s.$1, location: s.$2),
              )),
            ),
          )),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'హోమ్'),
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'విభాగాలు'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline), label: 'వీడియోలు'),
          NavigationDestination(icon: Icon(Icons.search), label: 'శోధన'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'నా ఖాతా'),
        ],
      ),
    );
  }
}
