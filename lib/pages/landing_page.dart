import 'package:flutter/material.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  Widget skeletonBox({
    double height = 20,
    double width = double.infinity,
    EdgeInsets margin = EdgeInsets.zero,
    BorderRadius borderRadius = const BorderRadius.all(Radius.circular(8)),
  }) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: borderRadius,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Bagian atas (gambar besar)
          Expanded(flex: 3, child: Container(color: Colors.grey[400])),

          // Bagian bawah (konten)
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  skeletonBox(
                    height: 40,
                    width: 220,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  skeletonBox(
                    height: 30,
                    width: 180,
                    margin: const EdgeInsets.only(top: 8, bottom: 24),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  skeletonBox(
                    height: 36,
                    width: double.infinity,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  skeletonBox(
                    height: 36,
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  skeletonBox(
                    height: 18,
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 16),
                  ),
                  skeletonBox(
                    height: 18,
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 8),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: const Text('Masuk ke Minteres'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
