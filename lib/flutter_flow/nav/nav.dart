import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? AllTasksWidget() : HomePageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? AllTasksWidget() : HomePageWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: InternshipListScreenWidget.routeName,
          path: InternshipListScreenWidget.routePath,
          builder: (context, params) => InternshipListScreenWidget(),
        ),
        FFRoute(
          name: AddInternshipWidget.routeName,
          path: AddInternshipWidget.routePath,
          builder: (context, params) => AddInternshipWidget(),
        ),
        FFRoute(
          name: SignUpWidget.routeName,
          path: SignUpWidget.routePath,
          builder: (context, params) => SignUpWidget(),
        ),
        FFRoute(
          name: QuizzWidget.routeName,
          path: QuizzWidget.routePath,
          builder: (context, params) => QuizzWidget(),
        ),
        FFRoute(
          name: InternershipDetailsWidget.routeName,
          path: InternershipDetailsWidget.routePath,
          builder: (context, params) => InternershipDetailsWidget(
            companyname: params.getParam(
              'companyname',
              ParamType.String,
            ),
            jobtitle: params.getParam(
              'jobtitle',
              ParamType.String,
            ),
            description: params.getParam(
              'description',
              ParamType.String,
            ),
            deadline: params.getParam(
              'deadline',
              ParamType.String,
            ),
            location: params.getParam(
              'location',
              ParamType.String,
            ),
            minsalary: params.getParam(
              'minsalary',
              ParamType.double,
            ),
            masalary: params.getParam(
              'masalary',
              ParamType.double,
            ),
            duration: params.getParam(
              'duration',
              ParamType.String,
            ),
            requirements: params.getParam(
              'requirements',
              ParamType.String,
            ),
            imagePath: params.getParam(
              'imagePath',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: QuizWidget.routeName,
          path: QuizWidget.routePath,
          builder: (context, params) => QuizWidget(),
        ),
        FFRoute(
          name: AddCoursesWidget.routeName,
          path: AddCoursesWidget.routePath,
          builder: (context, params) => AddCoursesWidget(),
        ),
        FFRoute(
          name: EditCoursePageWidget.routeName,
          path: EditCoursePageWidget.routePath,
          builder: (context, params) => EditCoursePageWidget(
            course: params.getParam(
              'course',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Courses'],
            ),
          ),
        ),
        FFRoute(
          name: CoursesViewWidget.routeName,
          path: CoursesViewWidget.routePath,
          builder: (context, params) => CoursesViewWidget(),
        ),
        FFRoute(
          name: CourseDetailsPageWidget.routeName,
          path: CourseDetailsPageWidget.routePath,
          asyncParams: {
            'course': getDoc(['Courses'], CoursesRecord.fromSnapshot),
          },
          builder: (context, params) => CourseDetailsPageWidget(
            course: params.getParam(
              'course',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: StudentInterfaceListWidget.routeName,
          path: StudentInterfaceListWidget.routePath,
          builder: (context, params) => StudentInterfaceListWidget(),
        ),
        FFRoute(
          name: ApplyInternershipStudentWidget.routeName,
          path: ApplyInternershipStudentWidget.routePath,
          builder: (context, params) => ApplyInternershipStudentWidget(
            company: params.getParam(
              'company',
              ParamType.String,
            ),
            jobtitle: params.getParam(
              'jobtitle',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ApplicationStudentWidget.routeName,
          path: ApplicationStudentWidget.routePath,
          builder: (context, params) => ApplicationStudentWidget(),
        ),
        FFRoute(
          name: InternershipTeacherWidget.routeName,
          path: InternershipTeacherWidget.routePath,
          builder: (context, params) => InternershipTeacherWidget(),
        ),
        FFRoute(
          name: InstructorlistWidget.routeName,
          path: InstructorlistWidget.routePath,
          builder: (context, params) => InstructorlistWidget(),
        ),
        FFRoute(
          name: CreateWidget.routeName,
          path: CreateWidget.routePath,
          builder: (context, params) => CreateWidget(),
        ),
        FFRoute(
          name: QuizListsWidget.routeName,
          path: QuizListsWidget.routePath,
          builder: (context, params) => QuizListsWidget(),
        ),
        FFRoute(
          name: QuizTakingWidget.routeName,
          path: QuizTakingWidget.routePath,
          builder: (context, params) => QuizTakingWidget(
            quizRef: params.getParam(
              'quizRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: QuizResultsWidget.routeName,
          path: QuizResultsWidget.routePath,
          builder: (context, params) => QuizResultsWidget(
            score: params.getParam(
              'score',
              ParamType.int,
            ),
            quuizREFF: params.getParam(
              'quuizREFF',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: ListSubmissionsWidget.routeName,
          path: ListSubmissionsWidget.routePath,
          builder: (context, params) => ListSubmissionsWidget(),
        ),
        FFRoute(
          name: QuestionsQuizzWidget.routeName,
          path: QuestionsQuizzWidget.routePath,
          builder: (context, params) => QuestionsQuizzWidget(
            refQUIZ: params.getParam(
              'refQUIZ',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: AddQuestionWidget.routeName,
          path: AddQuestionWidget.routePath,
          builder: (context, params) => AddQuestionWidget(
            quizRef: params.getParam(
              'quizRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: CreationQuizzWidget.routeName,
          path: CreationQuizzWidget.routePath,
          builder: (context, params) => CreationQuizzWidget(),
        ),
        FFRoute(
          name: AddPostForumWidget.routeName,
          path: AddPostForumWidget.routePath,
          builder: (context, params) => AddPostForumWidget(),
        ),
        FFRoute(
          name: EditInternshipWidget.routeName,
          path: EditInternshipWidget.routePath,
          builder: (context, params) => EditInternshipWidget(
            internershipedit: params.getParam(
              'internershipedit',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Internership'],
            ),
          ),
        ),
        FFRoute(
          name: AddPostPrivateGroupWidget.routeName,
          path: AddPostPrivateGroupWidget.routePath,
          builder: (context, params) => AddPostPrivateGroupWidget(
            groupppref: params.getParam(
              'groupppref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: EditQuizzWidget.routeName,
          path: EditQuizzWidget.routePath,
          builder: (context, params) => EditQuizzWidget(
            quizREF: params.getParam(
              'quizREF',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: UpdatePostForumWidget.routeName,
          path: UpdatePostForumWidget.routePath,
          builder: (context, params) => UpdatePostForumWidget(
            postRef: params.getParam(
              'postRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['post'],
            ),
          ),
        ),
        FFRoute(
          name: CommentsWidget.routeName,
          path: CommentsWidget.routePath,
          builder: (context, params) => CommentsWidget(
            docref: params.getParam(
              'docref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['post'],
            ),
            userref: params.getParam(
              'userref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['user'],
            ),
          ),
        ),
        FFRoute(
          name: ApplicationDetailsWidget.routeName,
          path: ApplicationDetailsWidget.routePath,
          builder: (context, params) => ApplicationDetailsWidget(
            jobtitle: params.getParam(
              'jobtitle',
              ParamType.String,
            ),
            companyname: params.getParam(
              'companyname',
              ParamType.String,
            ),
            firstname: params.getParam(
              'firstname',
              ParamType.String,
            ),
            lastname: params.getParam(
              'lastname',
              ParamType.String,
            ),
            email: params.getParam(
              'email',
              ParamType.String,
            ),
            phone: params.getParam(
              'phone',
              ParamType.String,
            ),
            motivationletter: params.getParam(
              'motivationletter',
              ParamType.String,
            ),
            status: params.getParam(
              'status',
              ParamType.String,
            ),
            imagePath: params.getParam(
              'imagePath',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: EditapplicationWidget.routeName,
          path: EditapplicationWidget.routePath,
          builder: (context, params) => EditapplicationWidget(
            applicationrefereence: params.getParam(
              'applicationrefereence',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Applications'],
            ),
          ),
        ),
        FFRoute(
          name: AllApplicationTeacherWidget.routeName,
          path: AllApplicationTeacherWidget.routePath,
          builder: (context, params) => AllApplicationTeacherWidget(),
        ),
        FFRoute(
          name: TeacherapplicationdetailsWidget.routeName,
          path: TeacherapplicationdetailsWidget.routePath,
          builder: (context, params) => TeacherapplicationdetailsWidget(
            jobname: params.getParam(
              'jobname',
              ParamType.String,
            ),
            companyname: params.getParam(
              'companyname',
              ParamType.String,
            ),
            firstname: params.getParam(
              'firstname',
              ParamType.String,
            ),
            lastname: params.getParam(
              'lastname',
              ParamType.String,
            ),
            email: params.getParam(
              'email',
              ParamType.String,
            ),
            phone: params.getParam(
              'phone',
              ParamType.String,
            ),
            motivationletter: params.getParam(
              'motivationletter',
              ParamType.String,
            ),
            status: params.getParam(
              'status',
              ParamType.String,
            ),
            applicationreference: params.getParam(
              'applicationreference',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Applications'],
            ),
            imagePath: params.getParam(
              'imagePath',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: MySubmissionsWidget.routeName,
          path: MySubmissionsWidget.routePath,
          builder: (context, params) => MySubmissionsWidget(),
        ),
        FFRoute(
          name: UpdateWidget.routeName,
          path: UpdateWidget.routePath,
          builder: (context, params) => UpdateWidget(
            trainReference: params.getParam(
              'trainReference',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Training'],
            ),
          ),
        ),
        FFRoute(
          name: PrivateGroupCopyWidget.routeName,
          path: PrivateGroupCopyWidget.routePath,
          builder: (context, params) => PrivateGroupCopyWidget(
            groupref: params.getParam(
              'groupref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: UpdatePostGroupWidget.routeName,
          path: UpdatePostGroupWidget.routePath,
          builder: (context, params) => UpdatePostGroupWidget(
            postRef: params.getParam(
              'postRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['post'],
            ),
          ),
        ),
        FFRoute(
          name: PlanningCalendarviewWidget.routeName,
          path: PlanningCalendarviewWidget.routePath,
          builder: (context, params) => PlanningCalendarviewWidget(),
        ),
        FFRoute(
          name: SavedCoursesWidget.routeName,
          path: SavedCoursesWidget.routePath,
          builder: (context, params) => SavedCoursesWidget(),
        ),
        FFRoute(
          name: CreatetestWidget.routeName,
          path: CreatetestWidget.routePath,
          builder: (context, params) => CreatetestWidget(),
        ),
        FFRoute(
          name: LogintestWidget.routeName,
          path: LogintestWidget.routePath,
          builder: (context, params) => LogintestWidget(),
        ),
        FFRoute(
          name: PublicForumWidget.routeName,
          path: PublicForumWidget.routePath,
          builder: (context, params) => PublicForumWidget(),
        ),
        FFRoute(
          name: PublicForumCopyCopyCopyCopyWidget.routeName,
          path: PublicForumCopyCopyCopyCopyWidget.routePath,
          builder: (context, params) => PublicForumCopyCopyCopyCopyWidget(),
        ),
        FFRoute(
          name: PublicForumCopyWidget.routeName,
          path: PublicForumCopyWidget.routePath,
          builder: (context, params) => PublicForumCopyWidget(),
        ),
        FFRoute(
          name: AddPostForumCopyWidget.routeName,
          path: AddPostForumCopyWidget.routePath,
          builder: (context, params) => AddPostForumCopyWidget(),
        ),
        FFRoute(
          name: AllgroupsWidget.routeName,
          path: AllgroupsWidget.routePath,
          builder: (context, params) => AllgroupsWidget(),
        ),
        FFRoute(
          name: CreateGroupWidget.routeName,
          path: CreateGroupWidget.routePath,
          builder: (context, params) => CreateGroupWidget(),
        ),
        FFRoute(
          name: GroupmembersWidget.routeName,
          path: GroupmembersWidget.routePath,
          builder: (context, params) => GroupmembersWidget(
            groupref: params.getParam(
              'groupref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['group'],
            ),
          ),
        ),
        FFRoute(
          name: AddPlanningWidget.routeName,
          path: AddPlanningWidget.routePath,
          builder: (context, params) => AddPlanningWidget(),
        ),
        FFRoute(
          name: EditPlanningWidget.routeName,
          path: EditPlanningWidget.routePath,
          builder: (context, params) => EditPlanningWidget(
            events: params.getParam(
              'events',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['Events'],
            ),
          ),
        ),
        FFRoute(
          name: QuizztakeWidget.routeName,
          path: QuizztakeWidget.routePath,
          builder: (context, params) => QuizztakeWidget(
            quizRef: params.getParam(
              'quizRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: InternershipDetailsTeacherWidget.routeName,
          path: InternershipDetailsTeacherWidget.routePath,
          builder: (context, params) => InternershipDetailsTeacherWidget(
            companyname: params.getParam(
              'companyname',
              ParamType.String,
            ),
            jobtitle: params.getParam(
              'jobtitle',
              ParamType.String,
            ),
            description: params.getParam(
              'description',
              ParamType.String,
            ),
            deadline: params.getParam(
              'deadline',
              ParamType.String,
            ),
            location: params.getParam(
              'location',
              ParamType.String,
            ),
            minsalary: params.getParam(
              'minsalary',
              ParamType.double,
            ),
            masalary: params.getParam(
              'masalary',
              ParamType.double,
            ),
            duration: params.getParam(
              'duration',
              ParamType.String,
            ),
            requirements: params.getParam(
              'requirements',
              ParamType.String,
            ),
            imagePath: params.getParam(
              'imagePath',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PublicForumCopy2Widget.routeName,
          path: PublicForumCopy2Widget.routePath,
          builder: (context, params) => PublicForumCopy2Widget(),
        ),
        FFRoute(
          name: ChatbotWidget.routeName,
          path: ChatbotWidget.routePath,
          builder: (context, params) => ChatbotWidget(),
        ),
        FFRoute(
          name: SharepageWidget.routeName,
          path: SharepageWidget.routePath,
          builder: (context, params) => SharepageWidget(),
        ),
        FFRoute(
          name: InterfaceChatsWidget.routeName,
          path: InterfaceChatsWidget.routePath,
          builder: (context, params) => InterfaceChatsWidget(),
        ),
        FFRoute(
          name: PrivateChatWidget.routeName,
          path: PrivateChatWidget.routePath,
          asyncParams: {
            'chatDocs': getDoc(['chat'], ChatRecord.fromSnapshot),
          },
          builder: (context, params) => PrivateChatWidget(
            chatDocs: params.getParam(
              'chatDocs',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ApiQuizPageWidget.routeName,
          path: ApiQuizPageWidget.routePath,
          builder: (context, params) => ApiQuizPageWidget(),
        ),
        FFRoute(
          name: NotificationStudentWidget.routeName,
          path: NotificationStudentWidget.routePath,
          builder: (context, params) => NotificationStudentWidget(),
        ),
        FFRoute(
          name: QuizResultsCopyWidget.routeName,
          path: QuizResultsCopyWidget.routePath,
          builder: (context, params) => QuizResultsCopyWidget(
            scoreApi: params.getParam(
              'scoreApi',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ContactInstructorWidget.routeName,
          path: ContactInstructorWidget.routePath,
          builder: (context, params) => ContactInstructorWidget(),
        ),
        FFRoute(
          name: InterfaceChatsCopyWidget.routeName,
          path: InterfaceChatsCopyWidget.routePath,
          builder: (context, params) => InterfaceChatsCopyWidget(),
        ),
        FFRoute(
          name: DetailPlanningWidget.routeName,
          path: DetailPlanningWidget.routePath,
          builder: (context, params) => DetailPlanningWidget(
            date: params.getParam(
              'date',
              ParamType.DateTime,
            ),
            titre: params.getParam(
              'titre',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: PublicForumCopy3Widget.routeName,
          path: PublicForumCopy3Widget.routePath,
          builder: (context, params) => PublicForumCopy3Widget(),
        ),
        FFRoute(
          name: HomePageStudentWidget.routeName,
          path: HomePageStudentWidget.routePath,
          builder: (context, params) => HomePageStudentWidget(),
        ),
        FFRoute(
          name: HomePageProfessorWidget.routeName,
          path: HomePageProfessorWidget.routePath,
          builder: (context, params) => HomePageProfessorWidget(),
        ),
        FFRoute(
          name: QuestionsQuizzCopyWidget.routeName,
          path: QuestionsQuizzCopyWidget.routePath,
          builder: (context, params) => QuestionsQuizzCopyWidget(
            refQUIZ: params.getParam(
              'refQUIZ',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['QuizzInfo'],
            ),
          ),
        ),
        FFRoute(
          name: ListLikesWidget.routeName,
          path: ListLikesWidget.routePath,
          asyncParams: {
            'likesRef': getDoc(['post'], PostRecord.fromSnapshot),
          },
          builder: (context, params) => ListLikesWidget(
            likesRef: params.getParam(
              'likesRef',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: TaskDetailsWidget.routeName,
          path: TaskDetailsWidget.routePath,
          asyncParams: {
            'training': getDoc(['Training'], TrainingRecord.fromSnapshot),
          },
          builder: (context, params) => TaskDetailsWidget(
            training: params.getParam(
              'training',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: TaskListWidget.routeName,
          path: TaskListWidget.routePath,
          builder: (context, params) => TaskListWidget(),
        ),
        FFRoute(
          name: AllTasksWidget.routeName,
          path: AllTasksWidget.routePath,
          builder: (context, params) => AllTasksWidget(),
        ),
        FFRoute(
          name: SubmisionListWidget.routeName,
          path: SubmisionListWidget.routePath,
          asyncParams: {
            'trainning': getDoc(['Training'], TrainingRecord.fromSnapshot),
          },
          builder: (context, params) => SubmisionListWidget(
            trainning: params.getParam(
              'trainning',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: CreateTaskWidget.routeName,
          path: CreateTaskWidget.routePath,
          builder: (context, params) => CreateTaskWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/homePage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
