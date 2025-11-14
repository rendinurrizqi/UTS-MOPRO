import 'package:flutter/material.dart';

class PostingPage extends StatelessWidget {
  const PostingPage({super.key});

  Widget skeletonBox({
    double height = 20,
    double width = double.infinity,
    EdgeInsets margin = EdgeInsets.zero,
    BorderRadius borderRadius = const BorderRadius.all(Radius.circular(12)),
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

  BottomNavigationBar buildBottomNav(BuildContext context, int currentIndex) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        if (index == currentIndex) return;
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, '/home');
            break;
          case 1:
            Navigator.pushReplacementNamed(context, '/search');
            break;
          case 2:
            Navigator.pushReplacementNamed(context, '/posting');
            break;
          case 3:
            Navigator.pushReplacementNamed(context, '/account');
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.add), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const currentIndex = 2;

    return Scaffold(
      bottomNavigationBar: buildBottomNav(context, currentIndex),
      body: Column(
        children: [
          Expanded(child: Container(color: Colors.white)),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                skeletonBox(
                  height: 16,
                  width: 80,
                  margin: const EdgeInsets.only(bottom: 16),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _postingItem(Icons.image, 'Galeri'),
                    _postingItem(Icons.camera_alt_outlined, 'Kamera'),
                    _postingItem(Icons.link, 'Link'),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Simulasi posting konten.'),
                        ),
                      );
                    },
                    child: const Text('Posting'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _postingItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: Colors.grey[700]),
        ),
        const SizedBox(height: 4),
        Text(label),
      ],
    );
  }
}
