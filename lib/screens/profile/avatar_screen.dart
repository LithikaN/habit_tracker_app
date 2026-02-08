import 'package:flutter/material.dart';
import '../../utils/styles.dart';

class AvatarScreen extends StatefulWidget {
  const AvatarScreen({super.key});

  @override
  State<AvatarScreen> createState() => _AvatarScreenState();
}

class _AvatarScreenState extends State<AvatarScreen> {
  final List<String> _avatars = [
    '👤', '🥷', '🤖', '⚡', '🐉', '🦊', '🦸', '🌌'
  ];
  String _selectedAvatar = '👤';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("CHOOSE IDENTITY", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w900)),
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          // Preview Circle
          Center(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 4),
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20)],
              ),
              child: CircleAvatar(
                radius: 60,
                backgroundColor: AppColors.cardBG,
                child: Text(_selectedAvatar, style: const TextStyle(fontSize: 60)),
              ),
            ),
          ),
          const SizedBox(height: 50),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(30),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, mainAxisSpacing: 20, crossAxisSpacing: 20
              ),
              itemCount: _avatars.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedAvatar == _avatars[index];
                return GestureDetector(
                  onTap: () => setState(() => _selectedAvatar = _avatars[index]),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.cardBG,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isSelected ? AppColors.primary : Colors.white10, width: 2),
                    ),
                    child: Center(child: Text(_avatars[index], style: const TextStyle(fontSize: 30))),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                onPressed: () => Navigator.pop(context, _selectedAvatar),
                child: const Text("CONFIRM IDENTITY", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ),
            ),
          )
        ],
      ),
    );
  }
}