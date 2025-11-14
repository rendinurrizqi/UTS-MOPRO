import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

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
    const currentIndex = 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: buildBottomNav(context, currentIndex),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              suffixIcon: const Icon(Icons.mic_none),
              filled: true,
              fillColor: Colors.grey[200],
              hintText: 'Cari ide di Minteres',
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // beberapa skeleton teks
          skeletonBox(height: 16, width: 120),
          const SizedBox(height: 8),
          skeletonBox(height: 16, width: 160),
          const SizedBox(height: 16),

          // grid campuran ukuran kartu
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.7,
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              final double height = (index % 3 == 0) ? 140 : 190;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  skeletonBox(
                    height: height,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  const SizedBox(height: 4),
                  skeletonBox(
                    height: 14,
                    width: 90,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
