import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget skeletonBox({
    double height = 20,
    double width = double.infinity,
    EdgeInsets margin = EdgeInsets.zero,
    BorderRadius borderRadius = const BorderRadius.all(Radius.circular(10)),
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
    const currentIndex = 3;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBar: buildBottomNav(context, currentIndex),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // bar atas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              skeletonBox(height: 22, width: 80),
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.share_outlined),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_horiz),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          Center(
            child: CircleAvatar(radius: 40, backgroundColor: Colors.grey[300]),
          ),
          const SizedBox(height: 12),
          Center(child: skeletonBox(height: 18, width: 120)),
          const SizedBox(height: 8),
          Center(child: skeletonBox(height: 14, width: 180)),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              skeletonBox(height: 28, width: 90),
              skeletonBox(height: 28, width: 90),
            ],
          ),
          const SizedBox(height: 16),

          skeletonBox(height: 16, width: 140),
          const SizedBox(height: 8),
          skeletonBox(height: 14, width: 200),
          const SizedBox(height: 16),

          Row(
            children: [
              skeletonBox(
                height: 24,
                width: 80,
                borderRadius: BorderRadius.circular(16),
              ),
              const SizedBox(width: 8),
              skeletonBox(
                height: 24,
                width: 80,
                borderRadius: BorderRadius.circular(16),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: skeletonBox(
                  height: 120,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: skeletonBox(
                  height: 120,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
