import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(
    const MaterialApp(
      // Hide the red DEBUG banner so the screen matches the Figma frame.
      debugShowCheckedModeBanner: false,
      home: Profile(),
    ),
  );
}

class Profile extends StatelessWidget {
  const Profile({super.key, this.useFlutterWidgets = true});

  // Change to false for plain containers, icons, rows and columns.
  final bool useFlutterWidgets;

  @override
  Widget build(BuildContext context) {
    // The Figma width is the maximum; narrower screens use the available width.
    return Center(
      child: SizedBox(
        width: 412,
        child: Scaffold(
          primary: false,
          backgroundColor: Color(0xFFF0F0F0),
          // The profile background continues behind the transparent AppBar.
          extendBodyBehindAppBar: useFlutterWidgets,
          appBar: useFlutterWidgets ? profileAppBar() : null,
          body: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    profileHeader(useFlutterWidgets),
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
          child: profileIcon('assets/images/scan.png', true),
        ),
        actionsPadding: EdgeInsets.only(right: 6),
        actions: [profileIcon('assets/images/more_profile.png', true)],
      ),
    ),
  );
}

Widget profileIcon(String iconPath, bool useFlutterWidgets) {
  if (useFlutterWidgets) {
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
  return Container(
    width: 38,
    height: 38,
    padding: EdgeInsets.all(9),
    child: Center(child: Image.asset(iconPath)),
  );
}

Widget profileAppBarRow() {
  return SizedBox(
    height: 38,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: [
          profileIcon('assets/images/scan.png', false),
          Spacer(),
          profileIcon('assets/images/more_profile.png', false),
        ],
      ),
    ),
  );
}

Widget profileHeader(bool useFlutterWidgets) {
  return SizedBox(
    height: 333,
    child: Stack(
      children: [
        Container(
          width: 412,
          height: 333,
          color: Color(0xFF4890BF),
        ),
        Positioned(
          top: -5,
          left: 0,
          right: 0,
          height: 333,
          child: Image.asset('assets/images/profile_background.png'),
        ),
        Column(
          children: [
            SizedBox(height: 86),
            profileSummary(),
          ],
        ),
        if (!useFlutterWidgets)
          Positioned(
            top: 65,
            left: 0,
            right: 0,
            child: profileAppBarRow(),
          ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 16,
          child: profileActions(useFlutterWidgets),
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
              BoxShadow(color: Color(0xFF6BB2D8), blurRadius: 10),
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
          color: Color(0xFFC3F1F1),
        ),
      ),
    ],
  );
}

Widget profileActions(bool useFlutterWidgets) {
  return Row(
    children: [
      profileButton(
        'assets/images/set_photo.png',
        'Set Photo',
        useFlutterWidgets,
      ),
      SizedBox(width: 8),
      profileButton('assets/images/edit.png', 'Edit Info', useFlutterWidgets),
      SizedBox(width: 8),
      profileButton(
        'assets/images/settings_profile.png',
        'Settings',
        useFlutterWidgets,
      ),
    ],
  );
}

Widget profileButton(String iconPath, String title, bool useFlutterWidgets) {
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
    child: useFlutterWidgets
        ? TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Color(0xFA63A1C9),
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
          )
        : Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Color(0xFA63A1C9),
            ),
            child: buttonContent,
          ),
  );
}

Widget profileDetails() {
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

Widget profileDetailItem(String info, String title) {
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
