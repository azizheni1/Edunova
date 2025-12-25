import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _SavedPost = prefs
              .getStringList('ff_SavedPost')
              ?.map((path) => path.ref)
              .toList() ??
          _SavedPost;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _currentUserRole = ' ';
  String get currentUserRole => _currentUserRole;
  set currentUserRole(String value) {
    _currentUserRole = value;
  }

  String _currentUserID = '';
  String get currentUserID => _currentUserID;
  set currentUserID(String value) {
    _currentUserID = value;
  }

  String _currentUserName = '';
  String get currentUserName => _currentUserName;
  set currentUserName(String value) {
    _currentUserName = value;
  }

  String _currentUserEmail = '';
  String get currentUserEmail => _currentUserEmail;
  set currentUserEmail(String value) {
    _currentUserEmail = value;
  }

  List<DocumentReference> _SavedPost = [];
  List<DocumentReference> get SavedPost => _SavedPost;
  set SavedPost(List<DocumentReference> value) {
    _SavedPost = value;
    prefs.setStringList('ff_SavedPost', value.map((x) => x.path).toList());
  }

  void addToSavedPost(DocumentReference value) {
    SavedPost.add(value);
    prefs.setStringList('ff_SavedPost', _SavedPost.map((x) => x.path).toList());
  }

  void removeFromSavedPost(DocumentReference value) {
    SavedPost.remove(value);
    prefs.setStringList('ff_SavedPost', _SavedPost.map((x) => x.path).toList());
  }

  void removeAtIndexFromSavedPost(int index) {
    SavedPost.removeAt(index);
    prefs.setStringList('ff_SavedPost', _SavedPost.map((x) => x.path).toList());
  }

  void updateSavedPostAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    SavedPost[index] = updateFn(_SavedPost[index]);
    prefs.setStringList('ff_SavedPost', _SavedPost.map((x) => x.path).toList());
  }

  void insertAtIndexInSavedPost(int index, DocumentReference value) {
    SavedPost.insert(index, value);
    prefs.setStringList('ff_SavedPost', _SavedPost.map((x) => x.path).toList());
  }

  List<String> _images = [];
  List<String> get images => _images;
  set images(List<String> value) {
    _images = value;
  }

  void addToImages(String value) {
    images.add(value);
  }

  void removeFromImages(String value) {
    images.remove(value);
  }

  void removeAtIndexFromImages(int index) {
    images.removeAt(index);
  }

  void updateImagesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    images[index] = updateFn(_images[index]);
  }

  void insertAtIndexInImages(int index, String value) {
    images.insert(index, value);
  }

  String _searchText = '';
  String get searchText => _searchText;
  set searchText(String value) {
    _searchText = value;
  }

  bool _searchActive = false;
  bool get searchActive => _searchActive;
  set searchActive(bool value) {
    _searchActive = value;
  }

  bool _searchActive2 = false;
  bool get searchActive2 => _searchActive2;
  set searchActive2(bool value) {
    _searchActive2 = value;
  }

  String _apiResponse = '';
  String get apiResponse => _apiResponse;
  set apiResponse(String value) {
    _apiResponse = value;
  }

  bool _searchActiveQuizz = false;
  bool get searchActiveQuizz => _searchActiveQuizz;
  set searchActiveQuizz(bool value) {
    _searchActiveQuizz = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
