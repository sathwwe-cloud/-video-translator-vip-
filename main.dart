import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void main() => runApp(const VideoTranslatorVip());

class VideoTranslatorVip extends StatelessWidget {
  const VideoTranslatorVip({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VIDEO TRANSLATOR VIP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6555D9)),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? videoName;
  bool busy = false;

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      withData: false,
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() => videoName = result.files.single.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VIDEO TRANSLATOR VIP',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF30266E), Color(0xFF17152C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.translate, size: 42, color: Color(0xFFB8AEFF)),
                SizedBox(height: 12),
                Text('បកប្រែវីដេអូជា​ខ្មែរ',
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text('Offline mode • Khmer subtitles • Khmer voice dubbing'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('១. ជ្រើសរើសវីដេអូ',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: busy ? null : pickVideo,
            icon: const Icon(Icons.video_library),
            label: const Text('ជ្រើសរើសវីដេអូ'),
          ),
          if (videoName != null) ...[
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.movie),
              title: Text(videoName!, maxLines: 2, overflow: TextOverflow.ellipsis),
              tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ],
          const SizedBox(height: 24),
          const Text('២. ការកំណត់',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ListTile(
            leading: Icon(Icons.language),
            title: Text('ភាសាដើម'),
            subtitle: Text('Auto detect'),
            trailing: Icon(Icons.auto_awesome),
          ),
          const ListTile(
            leading: Icon(Icons.g_translate),
            title: Text('ភាសាបកប្រែ'),
            subtitle: Text('Khmer (ខ្មែរ)'),
            trailing: Icon(Icons.check_circle, color: Colors.green),
          ),
          const ListTile(
            leading: Icon(Icons.subtitles),
            title: Text('លទ្ធផល'),
            subtitle: Text('អក្សររត់ពីក្រោម + សំឡេងខ្មែរ'),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: videoName == null || busy
                ? null
                : () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('កំពុងរៀបចំ'),
                        content: const Text(
                          'នេះជាកំណែ Prototype សម្រាប់សាកល្បង UI និងការជ្រើសរើសវីដេអូ។ '
                          'ម៉ាស៊ីនសម្គាល់សំឡេង Offline, ម៉ាស៊ីនបកប្រែ និងសំឡេង TTS ខ្មែរ '
                          'មិនទាន់បានភ្ជាប់ទេ ដូច្នេះមិនទាន់អាចបង្កើត MP4 បានឡើយ។',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('យល់ព្រម'),
                          ),
                        ],
                      ),
                    ),
            icon: const Icon(Icons.play_arrow),
            label: const Text('ចាប់ផ្តើមបកប្រែ'),
          ),
          const SizedBox(height: 18),
          const Text(
            'ចំណាំ៖ កំណែនេះមិនប្រើ API ទេ ប៉ុន្តែមុខងារ AI Offline ពេញលេញត្រូវការភ្ជាប់ និងសាកល្បងម៉ូដែល Whisper, translation និង Khmer TTS ជាមុន។',
            style: TextStyle(color: Colors.orangeAccent, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
