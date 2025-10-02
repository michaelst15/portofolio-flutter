import 'dart:math';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart'; // <- import Lottie

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  late List<_GlowDrop> _drops;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _drops = List.generate(40, (index) {
      return _GlowDrop(
        x: _random.nextDouble() * 400,
        speed: 50 + _random.nextDouble() * 120,
        length: 20 + _random.nextDouble() * 40,
        opacity: 0.2 + _random.nextDouble() * 0.4,
        color: Colors.blueAccent.withOpacity(0.5),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

void _showLinkedInPopup() async {
  const url = "https://www.linkedin.com/in/michaelst15/?originalSubdomain=id";
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(
    uri,
    mode: LaunchMode.platformDefault, // ✅ aman di Android & iOS
  )) {
    debugPrint("❌ Tidak bisa membuka $url");
  }
}

void _showProjectsPopup() {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Projects",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Center(
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: anim1,
              curve: Curves.easeOutBack,
              reverseCurve: Curves.easeInBack,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Projects",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Project 1: logo + title sejajar
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "lib/image/logo1.png",
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Image.asset(
                        "lib/image/title1.png",
                        width: 120,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // 🔹 Project 2: logo + title sejajar
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "lib/image/logo2.png",
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Image.asset(
                        "lib/image/title2.png",
                        width: 120,
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Close",
                      style: GoogleFonts.aBeeZee(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(opacity: anim1, child: child);
    },
  );
}


void _showSpecialistPopup() {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Specialist",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Center(
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: anim1,
              curve: Curves.easeOutBack,
              reverseCurve: Curves.easeInBack,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🔹 Frontend Web Developer
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "lib/image/web.png",
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Frontend Web Developer",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // 🔹 Mobile Apps Developer
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "lib/image/mobile.png",
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Mobile Apps Developer",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Close",
                      style: GoogleFonts.aBeeZee(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(opacity: anim1, child: child);
    },
  );
}




// Tambahkan function baru di dalam _Page1State
void _showSkillsPopup() {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Skills",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Center(
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: anim1,
              curve: Curves.easeOutBack,
              reverseCurve: Curves.easeInBack,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "My Skills",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Grid 2x2
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 3, // biar item horizontal agak panjang
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildSkillItem("React JS", "lib/image/react.webp"),
                      _buildSkillItem("NodeJs", "lib/image/nodejs.webp"),
                      _buildSkillItem("Flutter", "lib/image/flutter.webp"),
                      _buildSkillItem("Firebase", "lib/image/firebase.webp"),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // 🔹 MongoDB sendiri di bawah
                  Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 190, // lebar container sesuai konten, bisa diubah
                    child: _buildSkillItem("MongoDB", "lib/image/mongoDB.png"),
                  ),
                ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:  Text("Close", style: GoogleFonts.aBeeZee(color: Colors.white)),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(opacity: anim1, child: child);
    },
  );
}


Widget _buildSkillItem(String title, String imagePath) {
  double imageSize = (title == "Flutter") ? 30 : 60; // Flutter kecil, lain besar
  double iconBoxSize = 60; // 🔹 kotak tinggi tetap biar semua sejajar

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.5),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.blueAccent.withOpacity(0.6), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: Colors.blueAccent.withOpacity(0.4),
          blurRadius: 10,
          spreadRadius: 2,
        ),
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: iconBoxSize,
          height: iconBoxSize, // 🔹 semua icon ada di box tinggi sama
          child: Center(
            child: Image.asset(
              imagePath,
              width: imageSize,
              height: imageSize,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    ),
  );
}

void _showPortfolioPopup(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Portfolio",
    barrierColor: Colors.transparent, // biar cuma popup aja, ga ada overlay hitam
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, anim1, anim2) {
      return Stack(
        children: [
          Positioned(
            right: 130, // jarak dari kanan (biar di samping kiri icon)
            bottom: 30, // sejajar icon
            child: ScaleTransition(
              scale: CurvedAnimation(
                parent: anim1,
                curve: Curves.easeOutBack,
                reverseCurve: Curves.easeInBack,
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blueAccent, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.4),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "My Portfolio",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Saya seorang Frontend Web Developer dan Mobile Apps Developer.\n"
                      "Berfokus pada React, Flutter, dan solusi berbasis Firebase.",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(opacity: anim1, child: child);
    },
  );
}





void _showAboutMePopup() {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: "About Me",
    barrierColor: Colors.black.withOpacity(0.4),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (context, anim1, anim2) {
      // setelah 2 detik, tutup popup & tampilkan zoom
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.of(context).pop(); // tutup popup pertama
        _showLinkedInPopup(); // buka popup zoom ke LinkedIn
      });

      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Center(
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: anim1,
              curve: Curves.easeOutBack,
              reverseCurve: Curves.easeInBack,
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "lib/image/linkedin.png",
                    width: 130,
                    height: 130,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: Lottie.asset(
                      'lib/animasi/loading.json',
                      fit: BoxFit.contain,
                      repeat: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return FadeTransition(opacity: anim1, child: child);
    },
  );
}




  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: [
            // background + hujan glow
            CustomPaint(
              painter: _RainGlowPainter(
                drops: _drops,
                time: _controller.value,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black, Colors.grey],
                  ),
                ),
              ),
            ),

            // gambar + teks glow
            // 🔹 Foto + teks glow tetap di kiri atas
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 60, left: 20),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "lib/image/bangtob.png",
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 12),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        final glow = (sin(_controller.value * 2 * pi) + 1) / 2;
                        return Text(
                          "Michael Suparlan Tobing",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            decoration: TextDecoration.none,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                blurRadius: 10 + glow * 20,
                                color: Colors.blueAccent.withOpacity(0.8 + glow * 0.2),
                                offset: const Offset(0, 0),
                              ),
                              Shadow(
                                blurRadius: 20 + glow * 40,
                                color: Colors.cyanAccent.withOpacity(0.5 + glow * 0.3),
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Flutter.json di tengah horizontal, agak ke bawah header
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 130), // jarak dari atas, bisa diatur
                child: SizedBox(
                  width: 120,
                  height: 120,
                  child: Lottie.asset(
                    "lib/animasi/flutter.json",
                    repeat: true,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),


            // 🔥 4 kotak menu di tengah (grid, responsif)
            Center(
  child: Padding(
    padding: const EdgeInsets.all(20.0),
    child: GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2, // 2x2 kotak
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      children: [
        // 🔹 About Me
        GestureDetector(
          onTap: _showAboutMePopup,
          child: _buildMenuBox(Icons.person, "About Me"),
        ),

        // 🔹 Skills
        GestureDetector(
          onTap: _showSkillsPopup, // ✅ panggil popup skill
          child: _buildMenuBox(Icons.code, "Skills"),
        ),

        GestureDetector(
          onTap: _showProjectsPopup, // panggil popup Projects
          child: _buildMenuBox(Icons.folder, "Projects"),
        ),

        // 🔹 Contact
        GestureDetector(
          onTap: _showSpecialistPopup, // panggil popup Specialist
          child: _buildMenuBox(Icons.computer, "Specialist"),
        ),
      ],
    ),
  ),
),

Align(
  alignment: Alignment.bottomRight,
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: GestureDetector(
      onTap: () {
        _showPortfolioPopup(context); // 🔹 panggil popup kalau Lottie di klik
      },
      child: SizedBox(
        width: 120,
        height: 120,
        child: Lottie.asset(
          "lib/animasi/info.json",
          repeat: true,
          fit: BoxFit.contain,
        ),
      ),
    ),
  ),
),

          ],
        );
      },
    );
  }

  Widget _buildMenuBox(IconData icon, String title) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glow = (sin(_controller.value * 2 * pi) + 1) / 2;
        final glowColor = Colors.blueAccent;

        return Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: glowColor.withOpacity(0.6 + glow * 0.4),
                blurRadius: 20 + glow * 30,
                spreadRadius: 3 + glow * 4,
                offset: const Offset(0, 0),
              ),
            ],
            border: Border.all(
              color: glowColor.withOpacity(0.8 + glow * 0.2),
              width: 2,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 40, color: Colors.white),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GlowDrop {
  final double x;
  final double speed;
  final double length;
  final double opacity;
  final Color color;

  _GlowDrop({
    required this.x,
    required this.speed,
    required this.length,
    required this.opacity,
    required this.color,
  });
}

class _RainGlowPainter extends CustomPainter {
  final List<_GlowDrop> drops;
  final double time;

  _RainGlowPainter({required this.drops, required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.0;

    for (var drop in drops) {
      final y = (time * drop.speed * size.height) % size.height;
      paint.color = drop.color.withOpacity(drop.opacity);

      canvas.drawLine(
        Offset(drop.x % size.width, y),
        Offset(drop.x % size.width, y + drop.length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RainGlowPainter oldDelegate) => true;
}


void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Page1(),
      ),
    ),
  );
}
