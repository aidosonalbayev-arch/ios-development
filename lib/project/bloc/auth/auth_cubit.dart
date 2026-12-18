import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/app_settings.dart';
import '../../models/user_data.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  Future<void> login(String email, String password) async {
    // 1) Жүктелу күйі
    emit(const AuthLoading());

    // 2) Серверге сұраныс жібергендей 1 секунд күтеміз
    await Future.delayed(const Duration(seconds: 1));

    // 3) Register-де сақталған пайдаланушыны оқимыз
    final prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(savedUserKey);

    if (userJson == null) {
      emit(const AuthError('No account found. Please register first'));
      return;
    }

    UserData user = UserData.fromJson(jsonDecode(userJson));

    // 4) Email мен парольді тексереміз
    if (email.trim() == user.email && password == user.password) {
      await prefs.setBool(isLoggedInKey, true);
      currentUser.value = user; // Profile экраны бірден жаңарады
      emit(AuthSuccess(user.name, user.email));
    } else {
      emit(const AuthError('Wrong email or password'));
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(isLoggedInKey, false);
    currentUser.value = null;
    emit(const AuthInitial());
  }
}
