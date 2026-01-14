import 'package:flutter/material.dart';

class SyrianRevolutionFlag extends StatelessWidget {
  final double width;
  final double height;

  const SyrianRevolutionFlag({super.key, this.width = 30, this.height = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!, width: 0.5),
      ),
      child: Column(
        children: [
          Expanded(child: Container(color: const Color(0xFF007A3D))), // Green
          Expanded(
            child: Container(
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _star(), const SizedBox(width: 2),
                  _star(), const SizedBox(width: 2),
                  _star(),
                ],
              ),
            ),
          ),
          Expanded(child: Container(color: Colors.black)), // Black
        ],
      ),
    );
  }

  Widget _star() {
    return const Icon(Icons.star, color: Colors.red, size: 5); // 3 Red Stars
  }
}
