import 'package:flutter/material.dart';

// Every colour from the Figma design, in one place.
// Both screens import this file, so a colour has one name and one value.

// Shared by both screens.
const telegramBlue = Color(0xFF168BDB);
const mutedText = Color(0xFF82868A);
const selectedBackground = Color(0xFFDBEDF9);
const navBarBackground = Color(0xFFFEFEFE);

// Chat list screen.
const newChatButtonBlue = Color(0xFF168DDB);
const tabBarBackground = Color(0xFFFCFCFC);
const storyGreen = Color(0xFF01C775);
const storyBlue = Color(0xFF00A7F5);
// The ring around a story that has not been seen yet.
const storyGradient = LinearGradient(
  colors: [storyGreen, storyBlue],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
const storyRed = Color(0xFFE03A55);
const telegramGreen = Color(0xFF29B535);
const pinnedBackground = Color(0xFFD0E8F8);
const mutedPinnedBackground = Color(0xFFE6E7E8);

// Profile screen.
const profileBackground = Color(0xFFF0F0F0);
const profileHeaderBlue = Color(0xFF4890BF);
const profileActionBlue = Color(0xFA63A1C9);
const profileOnlineText = Color(0xFFC3F1F1);
const profileAvatarGlow = Color(0xFF6BB2D8);
const profileLabelText = Color(0xFA82868A);
