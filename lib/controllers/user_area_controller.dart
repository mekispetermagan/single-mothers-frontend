import 'package:flutter/foundation.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;

enum UserScreen {
  menu,
  announcements,
  story,
  getSupport,
  advices,
  game,
}


class UserAreaController extends ChangeNotifier {
  UserScreen _screen = UserScreen.menu;

  UserScreen get screen => _screen;

  void setReadAnnouncements() {
    _screen = UserScreen.announcements;
    notifyListeners();
  }

  void setStory() {
    _screen = UserScreen.story;
    notifyListeners();
  }

  void setGetSupport() {
    _screen = UserScreen.getSupport;
    notifyListeners();
  }

  void setAdvices() {
    _screen = UserScreen.advices;
    notifyListeners();
  }

  void setGame() {
    _screen = UserScreen.game;
    notifyListeners();
  }

  void reset() {
    _screen = UserScreen.menu;
    notifyListeners();
  }

}