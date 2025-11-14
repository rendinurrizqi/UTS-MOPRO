import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
    const currentIndex = 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minteres'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: buildBottomNav(context, currentIndex),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        children: [
          // chip rekomendasi
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                skeletonBox(
                  height: 30,
                  width: 90,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  borderRadius: BorderRadius.circular(20),
                ),
                skeletonBox(
                  height: 30,
                  width: 90,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  borderRadius: BorderRadius.circular(20),
                ),
                skeletonBox(
                  height: 30,
                  width: 90,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  borderRadius: BorderRadius.circular(20),
                ),
                skeletonBox(
                  height: 30,
                  width: 90,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  borderRadius: BorderRadius.circular(20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // grid card seperti pinterest (2 kolom simple)
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.6,
            ),
            itemCount: 10,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Klik konten #$index')),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    skeletonBox(
                      height: 180,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    const SizedBox(height: 4),
                    skeletonBox(
                      height: 16,
                      width: 90,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
