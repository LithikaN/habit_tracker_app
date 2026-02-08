import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "ESTABLISH OBJECTIVES",
      "description": "Define your daily missions. Small wins lead to massive breakthroughs.",
      "icon": "🎯"
    },
    {
      "title": "GAIN EXPERIENCE",
      "description": "Every completed habit earns you XP. Level up your life through discipline.",
      "icon": "⚡"
    },
    {
      "title": "MAINTAIN STREAKS",
      "description": "Don't break the chain. Use streak freezes wisely to keep the momentum.",
      "icon": "🔥"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Ensures a clean dark theme
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (value) => setState(() => _currentPage = value),
            itemCount: _onboardingData.length,
            itemBuilder: (context, index) => _buildPage(index),
          ),
          Positioned(
            bottom: 40, // Adjusted for better spacing on mobile
            left: 20,
            right: 20,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _onboardingData.length,
                    (index) => _buildDot(index),
                  ),
                ),
                const SizedBox(height: 40),
                
                // --- UPDATED PURPLE CONTINUE BUTTON ---
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage == _onboardingData.length - 1) {
                      Navigator.pushReplacementNamed(context, '/login'); 
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    minimumSize: const Size(double.infinity, 60), // Fixed height purple box
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15), // Rounded corners
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentPage == _onboardingData.length - 1
                        ? "BEGIN MISSION"
                        : "CONTINUE", // Your requested "CONTINUE" text
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2, // Modern spacing
                    ),
                  ),
                ),
                // ---------------------------------------
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Using a Container to mimic the target icon layout from your image
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Text(
              _onboardingData[index]["icon"]!,
              style: const TextStyle(fontSize: 80),
            ),
          ),
          const SizedBox(height: 60),
          Text(
            _onboardingData[index]["title"]!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.purpleAccent,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _onboardingData[index]["description"]!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16, 
              color: Colors.white70,
              height: 1.5, // Better readability
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: _currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.purpleAccent : Colors.white24,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}