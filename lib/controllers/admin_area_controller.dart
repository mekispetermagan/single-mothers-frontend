import 'package:flutter/foundation.dart';

enum AdminScreen {
  menu,
  reviewRegistrations,
  manageUsers,
  postAnnouncement,
  reviewStories,
  evaluateSurveys,
  viewReports,
}


class AdminAreaController extends ChangeNotifier {
  AdminScreen _screen = AdminScreen.menu;
  String? _postAnnouncementMessage;

  AdminScreen get screen => _screen;
  String? get postAnnouncementMessage => _postAnnouncementMessage;

  void setReviewRegistrations() {
    _screen = AdminScreen.reviewRegistrations;
    notifyListeners();
  }

  void setManageUsers() {
    _screen = AdminScreen.manageUsers;
    notifyListeners();
  }

  void setPostAnnouncement() {
    _screen = AdminScreen.postAnnouncement;
    notifyListeners();
  }

  void setReviewStories() {
    _screen = AdminScreen.reviewStories;
    notifyListeners();
  }

  void setEvaluateSurveys() {
    _screen = AdminScreen.evaluateSurveys;
    notifyListeners();
  }

  void setVieweports() {
    _screen = AdminScreen.viewReports;
    notifyListeners();
  }

  void reset() {
    _screen = AdminScreen.menu;
    notifyListeners();
  }

}
