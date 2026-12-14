import 'package:flutter/foundation.dart';

const String darkModeKey = 'app_theme_dark_mode';
const String userNameKey = 'user_display_name';
const String notesKey = 'saved_notes';
const String savedUserKey = 'saved_user'; // тіркелген пайдаланушы
const String isLoggedInKey = 'is_logged_in'; // кірді ме, жоқ па

final ValueNotifier<bool> isDarkMode = ValueNotifier(false);
