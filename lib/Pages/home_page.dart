import 'package:flutter/material.dart';
import 'package:shabadsagar_app/root_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shabadsagar_app/root_page.dart' show RootPage;


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int popupShownCount = 0;

  @override
  void initState() {
    super.initState();
    _checkPopup();
  }

  Future<void> _checkPopup() async {
    final prefs = await SharedPreferences.getInstance();
    popupShownCount = prefs.getInt("popupShown") ?? 0;

    if (popupShownCount == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showPopup());
    }
  }

  Future<void> _showPopup() async {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          width: 330,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "🎵 Welcome to Shabad Sagar",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "Your AI-powered Gurbani music assistant.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 25),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6A4BFF),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(140, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("popupShown", 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6A4BFF),
              Color(0xFF3E79FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // LOGO
              Container(
                height: 140,
                width: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.10),
                ),
                child: const Center(
                  child: Text(
                    "ਸ",
                    style: TextStyle(
                      fontSize: 78,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 45),

              const Text(
                "Shabad Sagar",
                style: TextStyle(
                  fontSize: 52,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                "Upload a Shabad. Discover the Notes.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.92),
                ),
              ),

              const SizedBox(height: 60),

              // ⭐ GET STARTED BUTTON ⭐
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RootPage(startIndex: 1),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.35),
                        blurRadius: 20,
                        spreadRadius: 3,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      color: Color(0xFF7B3BFF),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
