import 'package:flutter/material.dart';

import "package:single_mothers/screens.dart";
import "package:single_mothers/controllers.dart";
import "package:single_mothers/managers.dart";

class SingleMothersApp extends StatelessWidget {
  const SingleMothersApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFFE07A5F),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      home: AppRoot(),
      theme: ThemeData(
        colorScheme: scheme,
        scaffoldBackgroundColor: scheme.surface,
        fontFamily: 'Nunito',
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}


class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<StatefulWidget> createState() {
    return AppRootState();
  }
}


class AppRootState extends State<AppRoot> {
  final _sessionController = SessionController();
  final _loginManager = LoginManager();
  final _registrationManager = RegistrationManager();
  final _userAreaController = UserAreaController();
  final _adminAreaController = AdminAreaController();
  final _reviewRegistrationsManager = AdminReviewRegistrationsManager();
  final _postAnnouncementManager = AdminPostAnnouncementManager();
  final _readAnnouncementsManager = UserReadAnnouncementsManager();
  AppRootState();

  @override
  void initState() {
    super.initState();
    _sessionController.restoreSession();
  }

  Future<void> _submitLogin() async {
    await _sessionController.submitLogin(
      _loginManager.phone,
      _loginManager.pin,
    );

    if (_sessionController.status == SessionStatus.user) {
      _userAreaController.reset();
    } else if (_sessionController.status == SessionStatus.user) {
      _adminAreaController.reset();
    }
  }

  void _setReviewRegistrations() {
    _adminAreaController.setReviewRegistrations();
    _reviewRegistrationsManager.loadPendingUsers(
      token: _sessionController.token!,
      onUnauthorized: _sessionController.handleUnauthorized
    );
  }

  void _resetPostAnnouncement() {
    _adminAreaController.reset();
    _postAnnouncementManager.reset();
  }

  void _setReadAnnouncements() {
    _userAreaController.setReadAnnouncements();
    _readAnnouncementsManager.loadAnnouncements(
      token: _sessionController.token!,
      onUnauthorized: _sessionController.handleUnauthorized
    );
  }

  void _resetReadAnnouncements() {
    _userAreaController.reset();
    _readAnnouncementsManager.reset();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        _sessionController,
        _loginManager,
        _registrationManager,
        _userAreaController,
        _adminAreaController,
        _reviewRegistrationsManager,
        _postAnnouncementManager,
        _readAnnouncementsManager,
      ]),
      builder: (_, __) {
        return switch (_sessionController.status) {

          SessionStatus.restoring => const SplashScreen(),

          SessionStatus.loggedOut => OpeningScreen(
            loginCallback: _sessionController.startLogin,
            registerCallback: _sessionController.startRegister,
          ),

          SessionStatus.loggingIn => LoginScreen(
            phone: _loginManager.phone,
            pin: _loginManager.pin,
            numberIsValid: _loginManager.numberIsValid,
            canSubmit: _loginManager.canSubmit,
            onPhoneChanged: _loginManager.setPhone,
            onPinChanged: _loginManager.setPin,
            onSubmit: _submitLogin,
            message: _sessionController.loginMessage,
            clearMessage: _sessionController.clearLoginMessage,
          ),

          SessionStatus.registering => RegistrationScreen(
            data: _registrationManager.data,
            onFirstNameChanged: _registrationManager.setFirstName,
            onFurtherNamesChanged: _registrationManager.setFurtherNames,
            onAgeChanged: _registrationManager.setAge,
            onLocationChanged: _registrationManager.setLocation,
            onPhoneChanged: _registrationManager.setPhone,
            onPinChanged: _registrationManager.setPin,
            onSubmit: () => _sessionController.submitRegistration(
              registrationData: _registrationManager.data
            ),
            message: _sessionController.registrationMessage,
            clearMessage: _sessionController.clearRegistrationMessage,

          ),

          SessionStatus.pendingApproval => PendingApprovalScreen(
            name: _sessionController.name,
          ),

          SessionStatus.welcome => WelcomeScreen(
            name: _sessionController.name,
          ),

          SessionStatus.user => PopScope(
            canPop: _userAreaController.screen == UserScreen.menu,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop && _userAreaController.screen != UserScreen.menu) {
                _userAreaController.reset();
              }
            },
            child: switch (_userAreaController.screen) {
              UserScreen.menu => UserMenuScreen(
                onAnnouncements: _setReadAnnouncements,
                // onAnnouncements: _userAreaController.setReadAnnouncements,
                onStory: _userAreaController.setStory,
                onGetSupport: _userAreaController.setGetSupport,
                onAdvices: _userAreaController.setAdvices,
                onGame: _userAreaController.setGame,
              ),
              UserScreen.announcements => UserReadAnnouncementsScreen(
                message: _readAnnouncementsManager.message,
                clearMessage: _readAnnouncementsManager.clearMessage,
                announcements: _readAnnouncementsManager.announcements,
                onHome: _resetReadAnnouncements,
                onLogout:_sessionController.logout,

              ),
              UserScreen.story => UserStoryScreen(
                onReset: _userAreaController.reset,
              ),
              UserScreen.getSupport => UserGetSupportScreen(
                onReset: _userAreaController.reset,
              ),
              UserScreen.advices => UserAdvicesScreen(
                onReset: _userAreaController.reset,
              ),
              UserScreen.game => UserGameScreen(
                onReset: _userAreaController.reset,
              ),
            },
          ),

          SessionStatus.admin => PopScope(
            canPop: _adminAreaController.screen == AdminScreen.menu,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop && _adminAreaController.screen != AdminScreen.menu) {
                _adminAreaController.reset();
              }
            },
            child: switch (_adminAreaController.screen) {
              AdminScreen.menu => AdminMenuScreen(
                onReviewRegistrations: _setReviewRegistrations,
                onManageUsers: () {},
                onPostAnnouncement: _adminAreaController.setPostAnnouncement,
                onReviewStories: () {},
                onEvaluateSurveys: () {},
                onViewReports: () {},
              ),
              AdminScreen.reviewRegistrations => AdminReviewRegistrationsScreen(
                users: _reviewRegistrationsManager.users,
                getDecision: _reviewRegistrationsManager.decisionFor,
                onDecisionChanged: _reviewRegistrationsManager.setDecision,
                onSubmit: () => _reviewRegistrationsManager.submitReviews(
                  token: _sessionController.token!,
                  onUnauthorized: _sessionController.handleUnauthorized
                ),
                isLoading: _reviewRegistrationsManager.isLoading,
                isSubmitting: _reviewRegistrationsManager.isSubmitting,
                onHome: _adminAreaController.reset,
                onLogout: _sessionController.logout,
              ),
              AdminScreen.manageUsers => UserGetSupportScreen(
                onReset: _userAreaController.reset,
              ),
              AdminScreen.postAnnouncement => AdminPostAnnouncementScreen(
                title: _postAnnouncementManager.title,
                body: _postAnnouncementManager.body,
                anonymous: _postAnnouncementManager.anonymous,
                onTitleChanged: _postAnnouncementManager.setTitle,
                onBodyChanged: _postAnnouncementManager.setBody,
                onAnonymousChanged: _postAnnouncementManager.setAnonymous,
                onImagePicked: (image) => _postAnnouncementManager.setImage(
                  bytes: image.bytes,
                  filename: image.filename,
                ),
                onClearImage: _postAnnouncementManager.clearImage,
                imageFilename: _postAnnouncementManager.imageFilename,
                isSubmitEnabled: _postAnnouncementManager.isSubmitEnabled,
                titleError: _postAnnouncementManager.titleError,
                bodyError: _postAnnouncementManager.bodyError,
                message: _postAnnouncementManager.message,
                clearMessage: _postAnnouncementManager.clearMessage,
                onHome: _resetPostAnnouncement,
                onLogout: _sessionController.logout,
                onSubmit: () => _postAnnouncementManager.submitAnnouncement(
                  token: _sessionController.token!,
                  onUnauthorized: _sessionController.handleUnauthorized,
                ),
              ),
              AdminScreen.reviewStories => UserGetSupportScreen(
                onReset: _userAreaController.reset,
              ),
              AdminScreen.evaluateSurveys => UserAdvicesScreen(
                onReset: _userAreaController.reset,
              ),
              AdminScreen.viewReports => UserGameScreen(
                onReset: _userAreaController.reset,
              ),
            },
          ),

        };
      },
    );
  }
}


void main() {
  runApp(const SingleMothersApp());
}
