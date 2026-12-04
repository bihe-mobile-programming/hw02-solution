import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 412,
                height: 333,
                color: Color(0xFF4890BF),
                child: Image.asset('assets/images/profile_background.png'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 22,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 64,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Image.asset('assets/images/scan.png'),
                          ),
                          Spacer(),
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Image.asset(
                              'assets/images/more_profile.png',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Center(
                          child: Container(
                            width: 98,
                            height: 98,
                            decoration: BoxDecoration(
                              shape: .circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFF6BB2D8),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                'assets/images/Dino.png',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 18,
                        ),
                        Row(
                          mainAxisSize: .min,
                          children: [
                            Text(
                              'Diniosaur',
                              style: TextStyle(
                                fontSize: 20,
                                height: 1.1,
                                fontWeight: FontWeight(500),
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(
                              width: 4,
                            ),
                            SizedBox(
                              width: 18,
                              height: 18,
                              child: Image.asset(
                                'assets/images/premium_status_profile.png',
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'online',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: Color(0xFFC3F1F1),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 16,
                child: Row(
                  children: [
                    profileButton(
                      'assets/images/set_photo.png',
                      'Set Photo',
                    ),
                    SizedBox(width: 8),
                    profileButton(
                      'assets/images/edit.png',
                      'Edit Info',
                    ),
                    SizedBox(width: 8),
                    profileButton(
                      'assets/images/settings_profile.png',
                      'Settings',
                    ),
                  ],
                ),
              ),
            ],
          ),
          profileBody(),
          Spacer(),
          buildBottomNavBar(),
        ],
      ),
    );
  }
}

Widget profileButton(String iconUrl, String title) {
  return Expanded(
    child: Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xFA63A1C9),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 24,
            width: 24,
            child: Center(
              child: Image.asset(iconUrl),
            ),
          ),
          SizedBox(
            height: 4,
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight(500),
              color: Colors.white,
              height: 1.1,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget profileBody() {
  return Padding(
    padding: EdgeInsetsGeometry.symmetric(vertical: 6, horizontal: 12),
    child: Container(
      width: 388,
      height: 180,
      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          bodyItem('+888 888 888', 'Mobile'),
          SizedBox(
            height: 14,
          ),
          bodyItem('@dino', 'Bio'),
          SizedBox(
            height: 14,
          ),
          bodyItem('Feb 01, 2002 (24 years old)', 'Birthday'),
        ],
      ),
    ),
  );
}

Widget bodyItem(String info, String title) {
  return Column(
    mainAxisSize: .min,
    crossAxisAlignment: .start,
    children: [
      Text(
        info,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
      Text(
        title,
        style: TextStyle(fontSize: 12, height: 1.8, color: Color(0xFA82868A)),
      ),
    ],
  );
}

Widget buildBottomNavBar() {
  return Padding(
    padding: EdgeInsetsGeometry.symmetric(horizontal: 42, vertical: 32),
    child: Container(
      width: 328,
      height: 56,
      decoration: BoxDecoration(
        color: Color(0xFFFEFEFE),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            bottomNavBarItem(
              title: 'Chats',
              isSelected: false,
              isProfile: false,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 1),
                child: Image.asset('assets/images/chats.png'),
              ),
            ),
            bottomNavBarItem(
              title: 'Contacts',
              isSelected: false,
              isProfile: false,
              child: Container(
                padding: EdgeInsets.all(2),
                child: Image.asset('assets/images/contacts.png'),
              ),
            ),
            bottomNavBarItem(
              title: 'Settings',
              isSelected: false,
              isProfile: false,
              child: Container(
                padding: EdgeInsets.all(2),
                child: Image.asset('assets/images/settings.png'),
              ),
            ),
            bottomNavBarItem(
              title: 'Profile',
              isSelected: true,
              isProfile: true,
              child: Stack(
                alignment: AlignmentGeometry.bottomCenter,
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: AssetImage('assets/images/Dino.png'),
                  ),
                  Positioned(
                    left: 14,
                    bottom: 11,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: .circle,
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 4,
                          ),
                          decoration: BoxDecoration(
                            shape: .circle,
                            color: Color(0xFF168BDB),
                          ),
                          child: Text(
                            '1',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.2,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget bottomNavBarItem({
  required Widget child,
  required String title,
  required bool isSelected,
  required bool isProfile,
}) {
  return Flexible(
    child: Container(
      width: 80,
      height: 48,
      padding: EdgeInsets.symmetric(vertical: isProfile ? 2 : 5),
      decoration: isSelected
          ? BoxDecoration(
              color: Color(0xFFDBEDF9),
              borderRadius: BorderRadius.circular(24),
            )
          : null,
      child: Column(
        mainAxisSize: .max,
        children: [
          SizedBox(
            width: isProfile ? 32 : 24,
            height: isProfile ? 29 : 24,
            child: child,
          ),
          SizedBox(height: 3),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? Color(0xFF168BDB) : null,
              fontWeight: isSelected ? FontWeight(700) : FontWeight(500),
              fontSize: 11,
              height: 1,
            ),
          ),
        ],
      ),
    ),
  );
}
