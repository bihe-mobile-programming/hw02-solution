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

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.title,
    this.useFlutterWidgets = true,
  });

  final String title;
  // Change to false to see the same design with plain containers and rows.
  final bool useFlutterWidgets;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    // 412 is the Figma width. SizedBox also fits screens narrower than 412.
    return Center(
      child: SizedBox(
        width: 412,
        child: Scaffold(
          primary: false,
          backgroundColor: Color(0xFFFFFFFF),
          appBar: widget.useFlutterWidgets ? chatAppBar(widget.title) : null,
          body: Stack(
            children: [
              Column(
                children: [
                  if (!widget.useFlutterWidgets)
                    Padding(
                      padding: EdgeInsets.only(top: 52),
                      child: chatAppBarRow(context, widget.title),
                    ),
                  Expanded(child: chatBody(widget.useFlutterWidgets)),
                ],
              ),
              if (!widget.useFlutterWidgets)
                Positioned(
                  right: 20,
                  bottom: 102,
                  child: newChatButton(false),
                ),
            ],
          ),
          floatingActionButton: widget.useFlutterWidgets
              ? Padding(
                  // Scaffold already leaves 16 pixels at the right and bottom.
                  padding: EdgeInsets.only(right: 4, bottom: 86),
                  child: newChatButton(true),
                )
              : null,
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
        backgroundColor: Color(0xFFFFFFFF),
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
              color: Color(0xFF168BDB),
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

Widget chatAppBarRow(BuildContext context, String title) {
  return SizedBox(
    height: 64,
    child: Row(
      children: [
        SizedBox(width: 94, child: storyAvatars(false)),
        SizedBox(width: 24),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight(400),
              color: Color(0xFF168BDB),
            ),
          ),
        ),
        SizedBox(width: 29),
        Container(
          width: 48,
          height: 48,
          padding: EdgeInsets.all(14),
          child: Center(child: Image.asset('assets/images/search.png')),
        ),
        Container(
          width: 48,
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          child: Center(child: Image.asset('assets/images/more.png')),
        ),
      ],
    ),
  );
}

Widget newChatButton(bool useFlutterWidgets) {
  Widget icon = Image.asset(
    'assets/images/new_chat.png',
    width: 22,
    height: 22,
  );

  if (useFlutterWidgets) {
    return SizedBox(
      width: 46,
      height: 46,
      child: FloatingActionButton(
        tooltip: 'Start a chat',
        backgroundColor: Color(0xFF168DDB),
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

  return Container(
    width: 46,
    height: 46,
    decoration: BoxDecoration(
      color: Color(0xFF168DDB),
      shape: .circle,
    ),
    child: Center(child: icon),
  );
}

// Reuse the same design; only the true version responds to taps.
Widget makeTappable(bool useFlutterWidgets, Widget child) {
  if (useFlutterWidgets) {
    return InkWell(
      onTap: () {
        // Add this control's action here.
      },
      child: child,
    );
  }
  return child;
}

Widget storyAvatars([bool useFlutterWidgets = true]) {
  return Center(
    child: SizedBox(
      width: 76,
      height: 32,
      child: makeTappable(
        useFlutterWidgets,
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

Widget chatBody(bool useFlutterWidgets) {
  return Padding(
    padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
    child: Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: .start,
      crossAxisAlignment: .center,
      children: [
        buildTabBar(useFlutterWidgets),
        Expanded(
          child: chatList(useFlutterWidgets),
        ),
        buildBottomNavBar(),
      ],
    ),
  );
}

Widget buildTabBar(bool useFlutterWidgets) {
  return SizedBox(
    height: 52,
    width: 412,
    child: Center(
      child: Container(
        width: 388,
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
              useFlutterWidgets: useFlutterWidgets,
              isSelected: true,
              title: 'All Chats',
              isMuted: false,
            ),
            buildTabBarItem(
              useFlutterWidgets: useFlutterWidgets,
              isSelected: false,
              title: 'Groups',
              isMuted: true,
              messageCount: 6,
            ),
            buildTabBarItem(
              useFlutterWidgets: useFlutterWidgets,
              isSelected: false,
              title: 'WORK',
              isMuted: false,
              messageCount: 2,
            ),
            buildTabBarItem(
              useFlutterWidgets: useFlutterWidgets,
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
  required bool useFlutterWidgets,
  required bool isSelected,
  required String title,
  int? messageCount,
  required bool isMuted,
}) {
  bool hasMessageCount = messageCount != null;

  return Flexible(
    child: makeTappable(
      useFlutterWidgets,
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
                  color: isSelected ? Color(0xFF168BDB) : Color(0xFF82868A),
                  fontWeight: FontWeight(500),
                ),
              ),
              SizedBox(
                width: 4,
              ),
              if (hasMessageCount)
                // A minimum width instead of a fixed width: one digit still
                // makes a circle, and "12" or "99+" makes a wider pill.
                Container(
                  height: 16,
                  constraints: BoxConstraints(minWidth: 16),
                  alignment: .center,
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isMuted ? Color(0xFF82868A) : Color(0xFF168BDB),
                  ),
                  child: Text(
                    '$messageCount',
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
              begin: AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter,
            )
          : null,
    ),
    child: child,
  );
}

Widget chatList(bool useFlutterWidgets) {
  return Column(
    children: [
      chatItem(
        useFlutterWidgets: useFlutterWidgets,
        type: .saved,
        name: 'Saved Messages',
        lastMessageTime: 'Fri',
        lastMessage: 'IMG_420.png',
        lastMessageSender: '',
        isLastMessageFile: true,
        filePreviewPath: 'assets/images/file_preview.jpg',
        isMuted: true,
        isPinned: true,
        hasUnreadMessage: false,
        hasEmoji: false,
        child: ClipOval(
          child: Image.asset('assets/images/Saved.png', fit: BoxFit.cover),
        ),
        isOnline: false,
        hasStory: false,
        hasSeenTick: false,
      ),
      chatItem(
        useFlutterWidgets: useFlutterWidgets,
        type: .privateChat,
        name: 'Cat',
        lastMessageTime: '9:41',
        lastMessage: 'Table for four, 2 PM be there',
        lastMessageSender: '',
        isLastMessageFile: false,
        isMuted: false,
        isPinned: true,
        hasUnreadMessage: true,
        messageCount: 1,
        hasEmoji: true,
        emoji: 'assets/images/premium_status.png',
        child: ClipOval(
          child: Image.asset('assets/images/Cat.png', fit: BoxFit.cover),
        ),
        isOnline: true,
        hasStory: true,
        hasSeenTick: false,
      ),
      chatItem(
        useFlutterWidgets: useFlutterWidgets,
        type: .group,
        name: 'Digital Nomads',
        lastMessageTime: '9:22',
        lastMessage: 'We just reached 2,500 members!',
        lastMessageSender: 'Pepe',
        isLastMessageFile: false,
        isMuted: true,
        isPinned: false,
        hasUnreadMessage: false,
        hasEmoji: false,
        child: CircleAvatar(
          radius: 26,
          backgroundColor: Color(0xFF29B535),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Image.asset('assets/images/Trex.png'),
          ),
        ),
        isOnline: false,
        hasStory: false,
        hasSeenTick: false,
      ),
      chatItem(
        useFlutterWidgets: useFlutterWidgets,
        type: .privateChat,
        name: 'Penguin',
        lastMessageTime: '8:28',
        lastMessage: 'Check these out!',
        lastMessageSender: '',
        isLastMessageFile: false,
        isMuted: false,
        isPinned: false,
        hasUnreadMessage: true,
        messageCount: 1,
        hasEmoji: false,
        child: ClipOval(
          child: Image.asset('assets/images/Penguin.png', fit: BoxFit.cover),
        ),
        isOnline: false,
        hasStory: false,
        hasSeenTick: false,
      ),
      chatItem(
        useFlutterWidgets: useFlutterWidgets,
        type: .bot,
        name: 'Wallet',
        lastMessageTime: '8:12',
        lastMessage: 'This is text message asdsdfsd',
        lastMessageSender: '',
        isLastMessageFile: false,
        isMuted: false,
        isPinned: false,
        hasUnreadMessage: true,
        messageCount: 1,
        hasEmoji: true,
        emoji: 'assets/images/blue_check.png',
        child: ClipOval(
          child: Image.asset('assets/images/Bot.png', fit: BoxFit.cover),
        ),
        isOnline: false,
        hasStory: false,
        hasSeenTick: true,
      ),
    ],
  );
}

Widget chatItem({
  required bool useFlutterWidgets,
  required ChatItemType type,
  required String name,
  required String lastMessageTime,
  required String lastMessage,
  required String lastMessageSender,
  required bool isLastMessageFile,
  required bool isMuted,
  required bool isPinned,
  required bool hasUnreadMessage,
  required bool hasEmoji,
  required Widget child,
  required bool isOnline,
  required bool hasStory,
  required bool hasSeenTick,
  int? messageCount,
  String? emoji,
  String? filePreviewPath,
}) {
  bool hasMessageCount = messageCount != null;

  return Container(
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        chatItemAvatar(
          isOnline: isOnline,
          hasStory: hasStory,
          child: child,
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
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(500),
                      ),
                    ),
                  ),
                  if (type != ChatItemType.saved && isMuted)
                    Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: SizedBox(
                        width: 9,
                        height: 10,
                        child: Image.asset('assets/images/muted.png'),
                      ),
                    ),
                  if (type != ChatItemType.saved && hasEmoji && emoji != null)
                    Padding(
                      padding: EdgeInsetsGeometry.only(left: 4),
                      child: SizedBox(
                        width: 12,
                        height: 12,
                        child: Image.asset(emoji),
                      ),
                    ),
                ],
              ),
              SizedBox(
                height: 6,
              ),
              Row(
                children: [
                  if (type == ChatItemType.group)
                    Text(
                      '$lastMessageSender: ',
                      style: TextStyle(
                        color: Color(0xFF168BDB),
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(400),
                      ),
                    ),
                  if (isLastMessageFile && filePreviewPath != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        clipBehavior: Clip.antiAlias,
                        width: 18,
                        height: 18,
                        child: Image.asset(filePreviewPath),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      lastMessage,
                      maxLines: 1,
                      // The design ends long messages with "...".
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.2,
                        fontWeight: FontWeight(400),
                        color: isLastMessageFile
                            ? Color(0xFF168BDB)
                            : Color(0xFF82868A),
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
            if (isPinned)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: isMuted ? Color(0xFFE6E7E8) : Color(0xFFD0E8F8),
                ),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    if (hasSeenTick)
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
                        isMuted
                            ? 'assets/images/muted_pin.png'
                            : 'assets/images/unmuted_pin.png',
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      lastMessageTime,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: isMuted ? Color(0xFF82868A) : Color(0xFF168BDB),
                      ),
                    ),
                  ],
                ),
              ),
            if (!isPinned)
              Row(
                mainAxisSize: .min,
                children: [
                  if (hasSeenTick)
                    Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: SizedBox(
                        width: 16,
                        height: 8,
                        child: Image.asset('assets/images/seen.png'),
                      ),
                    ),
                  Text(
                    lastMessageTime,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      // In the design the time is blue next to the read ticks.
                      color: hasSeenTick
                          ? Color(0xFF168BDB)
                          : Color(0xFF82868A),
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
                if (type == ChatItemType.bot)
                  makeTappable(
                    useFlutterWidgets,
                    Container(
                      margin: EdgeInsets.only(right: hasMessageCount ? 6 : 0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Color(0xFF168BDB),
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
                if (hasMessageCount)
                  // Same idea as the tab bar badge: a circle for one digit,
                  // a pill for more.
                  Container(
                    height: 20,
                    constraints: BoxConstraints(minWidth: 20),
                    alignment: .center,
                    padding: EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xFF168BDB),
                    ),
                    child: Text(
                      '$messageCount',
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
