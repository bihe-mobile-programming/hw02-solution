import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';
import 'sizes.dart';

void main() {
  runApp(
    const MaterialApp(
      // Hide the red DEBUG banner so the screen matches the Figma frame.
      debugShowCheckedModeBanner: false,
      home: Profile(),
    ),
  );
}

// The height of the blue header in the Figma frame.
const profileHeaderHeight = 333.0;

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    // The Figma width is the maximum; narrower screens use the available width.
    return Center(
      child: SizedBox(
        width: designWidth,
        child: Scaffold(
          primary: false,
          backgroundColor: profileBackground,
          // The profile background continues behind the transparent AppBar.
          extendBodyBehindAppBar: true,
          appBar: profileAppBar(),
          body: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    profileHeader(),
                    profileDetails(),
                  ],
                ),
              ),
              buildBottomNavBar(),
            ],
          ),
        ),
      ),
    );
  }
}

PreferredSizeWidget profileAppBar() {
  return PreferredSize(
    preferredSize: Size.fromHeight(65 + 38),
    child: Padding(
      padding: EdgeInsets.only(top: 65),
      child: AppBar(
        primary: false,
        toolbarHeight: 38,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        // White status bar icons, because the header behind them is blue.
        systemOverlayStyle: SystemUiOverlayStyle.light,
        automaticallyImplyLeading: false,
        leadingWidth: 44,
        leading: Padding(
          padding: EdgeInsets.only(left: 6),
          child: profileIcon('assets/images/scan.png'),
        ),
        actionsPadding: EdgeInsets.only(right: 6),
        actions: [profileIcon('assets/images/more_profile.png')],
      ),
    ),
  );
}

Widget profileIcon(String iconPath) {
  return SizedBox(
    width: 38,
    height: 38,
    child: IconButton(
      padding: EdgeInsets.all(9),
      onPressed: () {
        // Add the scan or menu action here.
      },
      icon: Image.asset(iconPath, width: 20, height: 20),
    ),
  );
}

Widget profileHeader() {
  return SizedBox(
    height: profileHeaderHeight,
    child: Stack(
      children: [
        Container(
          width: designWidth,
          height: profileHeaderHeight,
          color: profileHeaderBlue,
        ),
        Positioned(
          top: -5,
          left: 0,
          right: 0,
          height: profileHeaderHeight,
          child: Image.asset('assets/images/profile_background.png'),
        ),
        Column(
          children: [
            SizedBox(height: 86),
            profileSummary(),
          ],
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 16,
          child: profileActions(),
        ),
      ],
    ),
  );
}

Widget profileSummary() {
  return Column(
    children: [
      Center(
        child: Container(
          width: 98,
          height: 98,
          decoration: BoxDecoration(
            shape: .circle,
            boxShadow: [
              BoxShadow(color: profileAvatarGlow, blurRadius: 10),
            ],
          ),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/images/Dino.png'),
          ),
        ),
      ),
      SizedBox(height: 18),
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
          SizedBox(width: 4),
          SizedBox(
            width: 18,
            height: 18,
            child: Image.asset('assets/images/premium_status_profile.png'),
          ),
        ],
      ),
      Text(
        'online',
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: profileOnlineText,
        ),
      ),
    ],
  );
}

Widget profileActions() {
  return Row(
    children: [
      profileButton(
        'assets/images/set_photo.png',
        'Set Photo',
      ),
      SizedBox(width: 8),
      profileButton('assets/images/edit.png', 'Edit Info'),
      SizedBox(width: 8),
      profileButton(
        'assets/images/settings_profile.png',
        'Settings',
      ),
    ],
  );
}

Widget profileButton(String iconPath, String title) {
  Widget buttonContent = Column(
    children: [
      SizedBox(
        height: 24,
        width: 24,
        child: Center(
          child: Image.asset(iconPath),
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
  );

  return Expanded(
    child: TextButton(
      style: TextButton.styleFrom(
        backgroundColor: profileActionBlue,
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      onPressed: () {
        // Add the action for this profile button here.
      },
      child: buttonContent,
    ),
  );
}

Widget profileDetails() {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
    child: Container(
      width: contentWidth,
      height: 180,
      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          profileDetailItem('+888 888 888', 'Mobile'),
          SizedBox(
            height: 14,
          ),
          profileDetailItem('@dino', 'Username'),
          SizedBox(
            height: 14,
          ),
          profileDetailItem('Feb 01, 2002 (24 years old)', 'Birthday'),
        ],
      ),
    ),
  );
}

Widget profileDetailItem(String value, String label) {
  return Column(
    mainAxisSize: .min,
    crossAxisAlignment: .start,
    children: [
      Text(
        value,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
      Text(
        label,
        style: TextStyle(fontSize: 12, height: 1.8, color: profileLabelText),
      ),
    ],
  );
}

Widget buildBottomNavBar() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 42, vertical: 32),
    child: Container(
      width: 328,
      height: 56,
      decoration: BoxDecoration(
        color: navBarBackground,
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
                alignment: Alignment.bottomCenter,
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
                            color: telegramBlue,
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
              color: selectedBackground,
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
              color: isSelected ? telegramBlue : null,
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
