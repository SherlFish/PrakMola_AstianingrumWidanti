import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const MyApp());
}

const List<Shadow> bayangan = [
  Shadow(color: Colors.black54, offset: Offset(0, 1), blurRadius: 4),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Homescreen Tia',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AspectRatio(
          aspectRatio: 9 / 20,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/wallpaper.jpg',
                fit: BoxFit.cover,
                ),

                Column(
                  children: [
                    StatusBar(),
                    const SizedBox(height: 36),
                    widgetJamDanCuaca(),
                    const Spacer(flex: 4),
                    googleSearchBar(),
                    const Spacer(flex: 7),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          Expanded(child: ikonAplikasi('assets/images/ic_chrome.png', 'Chrome')),
                          Expanded(child: ikonAplikasi('assets/images/ic_playstore.png', 'Play Store')),
                          Expanded(child: ikonAplikasi('assets/images/ic_settings.png', 'Settings')),
                          Expanded(child: ikonAplikasi('assets/images/ic_filemanager.png', 'File Manager')),

                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    pageIndicator(),
                    const SizedBox(height: 26),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          Expanded(child: ikonDock('assets/images/ic_phone.png')),
                          Expanded(child: ikonDock('assets/images/ic_messages.png')),
                          Expanded(child: ikonDock('assets/images/ic_gallery.png')),
                          Expanded(child: ikonDock('assets/images/ic_camera.png')),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    navigationBar(),
                    const SizedBox(height: 10),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget StatusBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 18, 10),
      child: Row(
        children: [
          const Text(
            '12:00',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              shadows: bayangan,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.phone_android, color: Colors.white, size: 15),
          const SizedBox(width: 4),
          const Icon(Icons.more_horiz, color: Colors.white, size: 16),
          const Spacer(),
          const Icon(Icons.bedtime, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          const Icon(Icons.notifications_off, color: Colors.white, size: 15),
          const SizedBox(width: 4),
          const Icon(Icons.signal_cellular_alt, color: Colors.white, size: 15),
          const Icon(Icons.signal_cellular_alt, color: Colors.white, size: 15),
          const SizedBox(width: 4),
          const Icon(Icons.wifi, color: Colors.white, size: 16),
          const SizedBox(width: 5),

          Container(
            width: 24,
            height: 13,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(4),
            ),
            child:const Text(
              '28',
              style: TextStyle(
                color: Colors.black,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget widgetJamDanCuaca() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '12:00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 52,
                  fontWeight: FontWeight.w500,
                  height: 1,
                  shadows: bayangan,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Monday, 1 January',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  shadows: bayangan,
                ),
              ),
            ],
          ),
          const Spacer(),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: 46,
                height: 36,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFC107),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),

                    const Positioned(
                      left: 0,
                      bottom: -6,
                      child: Icon(Icons.wb_sunny, color: Colors.white, size: 42),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Sunny',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  shadows: bayangan,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget googleSearchBar() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 22),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xCC2A2A2A),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Image.asset('assets/images/google_logo.png', width: 26, height: 26),
          const Spacer(),
          const Icon(Icons.search, color: Colors.white, size: 22),
          const SizedBox(width: 22),
          const Icon(Icons.mic, color: Colors.white, size: 22),
          const SizedBox(width: 22),
          const Icon(Icons.center_focus_strong, color: Colors.white, size: 22),
        ],
      ),
    );
  }

  Widget ikonAplikasi(String gambar, String nama){
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(gambar, width: 54, height: 54, fit: BoxFit.cover),
        ),
        const SizedBox(height: 6),
        Text(
          nama,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            shadows: bayangan,
          ),
        ),
      ],
    );
  }

  Widget ikonDock(String gambar) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(gambar, width: 54, height: 54, fit: BoxFit.cover),
      ),
    );
  }

  Widget pageIndicator() {
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Color(0x99202020),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search, color: Colors.white, size: 14),
          SizedBox(width: 4),
          Text(
            'Pencarian',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget navigationBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2.5),
          ),
        ),
        const SizedBox(width: 56),
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2.5),
          ),
        ),
        const SizedBox(width: 56),
        const RotatedBox(
          quarterTurns: 2,
          child: Icon(Icons.play_arrow, color: Colors.white, size: 26),
        ),
      ],
    );
  }
}