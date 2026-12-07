import 'package:flutter/material.dart';

enum ChatItemType { saved, privateChat, bot, group }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hide the red DEBUG banner so the screen matches the Figma frame.
      debugShowCheckedModeBanner: false,
      title: 'Telegram Clone',
      home: HomePage(title: 'Telegram'),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.title,
  });

  static const telegramBlue = Color(0xFF168BDB);
  static const telegramButtonBlue = Color(0xFF168DDB);
  static const mutedText = Color(0xFF82868A);
  static const surface = Color(0xFFFFFFFF);
  static const designWidth = 412.0;
  static const contentWidth = 388.0;

  final String title;

  @override
  Widget build(BuildContext context) {
    // HomePage.designWidth is the Figma frame width.
    return Center(
      child: SizedBox(
        width: HomePage.designWidth,
        child: Scaffold(
          primary: false,
          backgroundColor: HomePage.surface,
          appBar: chatAppBar(title),
          body: Stack(
            children: [
              Column(
                children: [
                  Expanded(child: chatBody()),
                ],
              ),
            ],
          ),
          floatingActionButton: Padding(
            // Scaffold already leaves 16 pixels at the right and bottom.
            padding: EdgeInsets.only(right: 4, bottom: 86),
            child: newChatButton(),
          ),
        ),
      ),
    );
  }
}

PreferredSizeWidget? chatAppBar(String title) {
  return PreferredSize(
    preferredSize: Size.fromHeight(52 + 64),
    child: Padding(
      padding: EdgeInsets.only(top: 52),
      child: AppBar(
        primary: false,
        toolbarHeight: 64,
        centerTitle: false,
        titleSpacing: 24,
        // titleSpacing adds 24 on both sides; 5 more before actions makes 29.
        actionsPadding: EdgeInsets.only(left: 5),
        backgroundColor: HomePage.surface,
        leadingWidth: 94,
        leading: storyAvatars(),
        title: SizedBox(
          width: double.infinity,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight(400),
              color: HomePage.telegramBlue,
            ),
          ),
        ),
        actions: [
          SizedBox(
            width: 48,
            height: 48,
            child: IconButton(
              padding: EdgeInsets.all(14),
              onPressed: () {},
              icon: Image.asset('assets/images/search.png'),
              iconSize: 20,
            ),
          ),
          SizedBox(
            width: 48,
            height: 48,
            child: IconButton(
              padding: EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              onPressed: () {},
              icon: Image.asset('assets/images/more.png'),
              iconSize: 20,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget newChatButton() {
  Widget icon = Image.asset(
    'assets/images/new_chat.png',
    width: 22,
    height: 22,
  );

  return SizedBox(
    width: 46,
    height: 46,
    child: FloatingActionButton(
      tooltip: 'Start a chat',
      backgroundColor: HomePage.telegramButtonBlue,
      elevation: 0,
      shape: CircleBorder(),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      onPressed: () {
        // Add the code for starting a chat here when that screen is ready.
      },
      child: Center(child: icon),
    ),
  );
}

Widget makeTappable(Widget child) {
  return InkWell(
    onTap: () {
      // Add this control's action here.
    },
    child: child,
  );
}

Widget storyAvatars() {
  return Center(
    child: SizedBox(
      width: 76,
      height: 32,
      child: makeTappable(
        Stack(
          children: [
            Stack(
              children: [
                Positioned(
                  left: 44,
                  child: buildCircle(
                    32,
                    firstColor: Color(0xFF01C775),
                    secondColor: Color(0xFF00A7F5),
                  ),
                ),
                Positioned(
                  left: 22,
                  child: buildCircle(
                    32,
                    firstColor: Color(0xFF01C775),
                    secondColor: Color(0xFF00A7F5),
                  ),
                ),
                Positioned(
                  left: 0,
                  child: buildCircle(
                    32,
                    firstColor: Color(0xFFE03A55),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(2),
              child: Stack(
                children: [
                  Positioned(
                    left: 44,
                    child: buildCircle(
                      28,
                      firstColor: Color(0xFFFFFFFF),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/Pepe.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 22,
                    child: buildCircle(
                      28,
                      firstColor: Color(0xFFFFFFFF),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/Dog.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    child: buildCircle(
                      28,
                      firstColor: Color(0xFFFFFFFF),
                      child: CircleAvatar(
                        backgroundColor: Color(0xFFE03A55),
                        child: Image.asset('assets/images/Strawberry.png'),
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

Widget chatBody() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 12),
    child: Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: .start,
      crossAxisAlignment: .center,
      children: [
        buildTabBar(),
        Expanded(
          child: chatList(),
        ),
        buildBottomNavBar(),
      ],
    ),
  );
}

Widget buildTabBar() {
  return SizedBox(
    height: 52,
    width: HomePage.designWidth,
    child: Center(
      child: Container(
        width: HomePage.contentWidth,
        height: 36,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Color(0xFFFCFCFC),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 5,
            ),
          ],
        ),
        child: Row(
          children: [
            buildTabBarItem(
              isSelected: true,
              title: 'All Chats',
              isMuted: false,
            ),
            buildTabBarItem(
              isSelected: false,
              title: 'Groups',
              isMuted: true,
              unreadCount: 6,
            ),
            buildTabBarItem(
              isSelected: false,
              title: 'WORK',
              isMuted: false,
              unreadCount: 2,
            ),
            buildTabBarItem(
              isSelected: false,
              title: "Bots",
              isMuted: true,
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildTabBarItem({
  required bool isSelected,
  required String title,
  int? unreadCount,
  required bool isMuted,
}) {
  bool hasUnreadCount = unreadCount != null;

  return Flexible(
    child: makeTappable(
      Container(
        width: 95,
        height: 28,
        decoration: isSelected
            ? BoxDecoration(
                color: Color(0xFFDBEDF9),
                borderRadius: BorderRadius.circular(14),
              )
            : null,
        child: Center(
          child: Row(
            mainAxisSize: .min,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isSelected
                      ? HomePage.telegramBlue
                      : HomePage.mutedText,
                  fontWeight: FontWeight(500),
                ),
              ),
              SizedBox(
                width: 4,
              ),
              if (hasUnreadCount)
                // A minimum width instead of a fixed width: one digit still
                // makes a circle, and "12" or "99+" makes a wider pill.
                Container(
                  height: 16,
                  constraints: BoxConstraints(minWidth: 16),
                  alignment: .center,
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isMuted ? HomePage.mutedText : HomePage.telegramBlue,
                  ),
                  child: Text(
                    '$unreadCount',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight(400),
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget buildCircle(
  double diameter, {
  double? padding,
  Color? firstColor,
  Color? secondColor,
  Widget? child,
}) {
  bool isGradient = (firstColor != null && secondColor != null);
  return Container(
    width: diameter,
    height: diameter,
    padding: EdgeInsets.all(padding ?? 1.5),
    decoration: BoxDecoration(
      shape: .circle,
      color: isGradient ? null : firstColor ?? secondColor,
      gradient: isGradient
          ? LinearGradient(
              colors: [firstColor, secondColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
          : null,
    ),
    child: child,
  );
}

// The data for one row of the chat list.
// An optional value that is null means "the row does not show it". This
// replaces pairs such as hasEmoji + emoji, which could disagree.
class Chat {
  const Chat({
    required this.chatType,
    required this.displayName,
    required this.avatarWidget,
    required this.lastMessagePreview,
    required this.lastMessageTime,
    this.previewSenderName,
    this.filePreviewAssetPath,
    this.statusIconAssetPath,
    this.unreadCount,
    this.isMuted = false,
    this.isPinned = false,
    this.isOnline = false,
    this.hasStory = false,
    this.hasSeenTick = false,
  });

  final ChatItemType chatType;
  final String displayName;
  final Widget avatarWidget;
  final String lastMessagePreview;
  final String lastMessageTime;
  final String? previewSenderName;
  final String? filePreviewAssetPath;
  final String? statusIconAssetPath;
  final int? unreadCount;
  final bool isMuted;
  final bool isPinned;
  final bool isOnline;
  final bool hasStory;
  final bool hasSeenTick;
}

final List<Chat> chats = [
  Chat(
    chatType: .saved,
    displayName: 'Saved Messages',
    lastMessageTime: 'Fri',
    lastMessagePreview: 'IMG_420.png',
    filePreviewAssetPath: 'assets/images/file_preview.jpg',
    isMuted: true,
    isPinned: true,
    avatarWidget: ClipOval(
      child: Image.asset('assets/images/Saved.png', fit: BoxFit.cover),
    ),
  ),
  Chat(
    chatType: .privateChat,
    displayName: 'Cat',
    lastMessageTime: '9:41',
    lastMessagePreview: 'Table for four, 2 PM be there',
    isPinned: true,
    unreadCount: 1,
    statusIconAssetPath: 'assets/images/premium_status.png',
    avatarWidget: ClipOval(
      child: Image.asset('assets/images/Cat.png', fit: BoxFit.cover),
    ),
    isOnline: true,
    hasStory: true,
  ),
  Chat(
    chatType: .group,
    displayName: 'Digital Nomads',
    lastMessageTime: '9:22',
    lastMessagePreview: 'We just reached 2,500 members!',
    previewSenderName: 'Pepe',
    isMuted: true,
    avatarWidget: CircleAvatar(
      radius: 26,
      backgroundColor: Color(0xFF29B535),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset('assets/images/Trex.png'),
      ),
    ),
  ),
  Chat(
    chatType: .privateChat,
    displayName: 'Penguin',
    lastMessageTime: '8:28',
    lastMessagePreview: 'Check these out!',
    unreadCount: 1,
    avatarWidget: ClipOval(
      child: Image.asset('assets/images/Penguin.png', fit: BoxFit.cover),
    ),
  ),
  Chat(
    chatType: .bot,
    displayName: 'Wallet',
    lastMessageTime: '8:12',
    lastMessagePreview: 'This is text message asdsdfsd',
    unreadCount: 1,
    statusIconAssetPath: 'assets/images/blue_check.png',
    avatarWidget: ClipOval(
      child: Image.asset('assets/images/Bot.png', fit: BoxFit.cover),
    ),
    hasSeenTick: true,
  ),
];

Widget chatList() {
  return Column(
    children: [
      // One row for each chat in the list above.
      for (Chat chat in chats) chatItem(chat),
    ],
  );
}

Widget chatItem(Chat chat) {
  bool hasUnreadCount = chat.unreadCount != null;

  return Container(
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        chatItemAvatar(
          isOnline: chat.isOnline,
          hasStory: chat.hasStory,
          child: chat.avatarWidget,
        ),
        SizedBox(
          width: 12,
        ),
        Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  // Flexible lets a long name shrink and end with "..."
                  // instead of pushing the icons off the row.
                  Flexible(
                    child: Text(
                      chat.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(500),
                      ),
                    ),
                  ),
                  if (chat.chatType != ChatItemType.saved && chat.isMuted)
                    Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: SizedBox(
                        width: 9,
                        height: 10,
                        child: Image.asset('assets/images/muted.png'),
                      ),
                    ),
                  if (chat.chatType != ChatItemType.saved &&
                      chat.statusIconAssetPath != null)
                    Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: SizedBox(
                        width: 12,
                        height: 12,
                        child: Image.asset(chat.statusIconAssetPath!),
                      ),
                    ),
                ],
              ),
              SizedBox(
                height: 6,
              ),
              Row(
                children: [
                  if (chat.chatType == ChatItemType.group &&
                      chat.previewSenderName != null)
                    Text(
                      '${chat.previewSenderName}: ',
                      style: TextStyle(
                        color: HomePage.telegramBlue,
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(400),
                      ),
                    ),
                  if (chat.filePreviewAssetPath != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        clipBehavior: Clip.antiAlias,
                        width: 18,
                        height: 18,
                        child: Image.asset(chat.filePreviewAssetPath!),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      chat.lastMessagePreview,
                      maxLines: 1,
                      // The design ends long messages with "...".
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(400),
                        color: chat.filePreviewAssetPath != null
                            ? HomePage.telegramBlue
                            : HomePage.mutedText,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          width: 12,
        ),
        Column(
          crossAxisAlignment: .end,
          children: [
            if (chat.isPinned)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: chat.isMuted
                      ? const Color(0xFFE6E7E8)
                      : const Color(0xFFD0E8F8),
                ),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    if (chat.hasSeenTick)
                      Padding(
                        padding: const EdgeInsets.only(right: 6.0),
                        child: SizedBox(
                          width: 16,
                          height: 8,
                          child: Image.asset('assets/images/seen.png'),
                        ),
                      ),
                    SizedBox(
                      width: 10,
                      height: 10,
                      child: Image.asset(
                        chat.isMuted
                            ? 'assets/images/muted_pin.png'
                            : 'assets/images/unmuted_pin.png',
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      chat.lastMessageTime,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: chat.isMuted
                            ? HomePage.mutedText
                            : HomePage.telegramBlue,
                      ),
                    ),
                  ],
                ),
              ),
            if (!chat.isPinned)
              Row(
                mainAxisSize: .min,
                children: [
                  if (chat.hasSeenTick)
                    Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: SizedBox(
                        width: 16,
                        height: 8,
                        child: Image.asset('assets/images/seen.png'),
                      ),
                    ),
                  Text(
                    chat.lastMessageTime,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      // In the design the time is blue next to the read ticks.
                      color: chat.hasSeenTick
                          ? HomePage.telegramBlue
                          : HomePage.mutedText,
                    ),
                  ),
                ],
              ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisSize: .min,
              children: [
                if (chat.chatType == ChatItemType.bot)
                  makeTappable(
                    Container(
                      margin: EdgeInsets.only(right: hasUnreadCount ? 6 : 0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: HomePage.telegramBlue,
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 13,
                      ),
                      child: Text(
                        'Open',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.1,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                if (hasUnreadCount)
                  // Same idea as the tab bar badge: a circle for one digit,
                  // a pill for more.
                  Container(
                    height: 20,
                    constraints: BoxConstraints(minWidth: 20),
                    alignment: .center,
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: HomePage.telegramBlue,
                    ),
                    child: Text(
                      '${chat.unreadCount}',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.1,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}

Widget chatItemAvatar({
  required bool isOnline,
  required bool hasStory,
  required Widget child,
}) {
  return SizedBox(
    height: 52,
    width: 52,
    child: Stack(
      children: [
        buildCircle(
          52,
          padding: hasStory ? 2 : 0,
          firstColor: hasStory ? Color(0xFF01C775) : null,
          secondColor: hasStory ? Color(0xFF00A7F5) : null,
          child: hasStory
              ? buildCircle(
                  50,
                  firstColor: Colors.white,
                  child: child,
                )
              : child,
        ),
        if (isOnline)
          Positioned(
            top: 39,
            left: 39,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(shape: .circle, color: Colors.white),
              child: Center(
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Color(0xFF29B535),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget buildBottomNavBar() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 42, vertical: 32),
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
              isSelected: true,
              isProfile: false,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 1),
                child: Image.asset('assets/images/chats_selected.png'),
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
              isSelected: false,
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
