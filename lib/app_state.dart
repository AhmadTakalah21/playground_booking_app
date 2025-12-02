// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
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
      _isIntro = prefs.getBool('ff_isIntro') ?? _isIntro;
    });
    _safeInit(() {
      _isLogIn = prefs.getBool('ff_isLogIn') ?? _isLogIn;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_userData')) {
        try {
          final serializedData = prefs.getString('ff_userData') ?? '{}';
          _userData =
              UserModelStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _searchList = prefs.getStringList('ff_searchList') ?? _searchList;
    });
    _safeInit(() {
      _notification = prefs.getBool('ff_notification') ?? _notification;
    });
    _safeInit(() {
      _messages = prefs.getBool('ff_messages') ?? _messages;
    });
    _safeInit(() {
      _face = prefs.getBool('ff_face') ?? _face;
    });
    _safeInit(() {
      _darkMode = prefs.getBool('ff_darkMode') ?? _darkMode;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isIntro = false;
  bool get isIntro => _isIntro;
  set isIntro(bool value) {
    _isIntro = value;
    prefs.setBool('ff_isIntro', value);
  }

  bool _isLogIn = false;
  bool get isLogIn => _isLogIn;
  set isLogIn(bool value) {
    _isLogIn = value;
    prefs.setBool('ff_isLogIn', value);
  }

  List<OnboardingModelStruct> _onboardingList = [
    OnboardingModelStruct.fromSerializableMap(jsonDecode(
        '{\"bgImage\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/uyk6u4lroof7/Onboarding-1-bg.png\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/8ri8s008la6s/img_1.png\",\"title\":\"One-step solution to book\",\"subTitle\":\"The process of tracking a mobile number is straightforward a person can enter the phone number.\"}')),
    OnboardingModelStruct.fromSerializableMap(jsonDecode(
        '{\"bgImage\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/kh53b5m3ed4x/Onboarding-2-bg.png\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/tlsaknhmdnee/img_2.png\",\"title\":\"Search ground want book\",\"subTitle\":\"He took me for a ride on his He gave me a ride on his had my first ride in a limousine\"}')),
    OnboardingModelStruct.fromSerializableMap(jsonDecode(
        '{\"bgImage\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/8eocx796i6md/Onboarding-3-bg.png\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/qtaxm9qabnfh/img_3.png\",\"title\":\"Will get about tournament\",\"subTitle\":\"Some of the most common types of tournaments are Knock-out or Elimination Tournament\"}'))
  ];
  List<OnboardingModelStruct> get onboardingList => _onboardingList;
  set onboardingList(List<OnboardingModelStruct> value) {
    _onboardingList = value;
  }

  UserModelStruct _userData = UserModelStruct.fromSerializableMap(jsonDecode(
      '{\"firstName\":\"Ronald\",\"lastName\":\"Richards\",\"email\":\"ronaldrichards@gmail.com\",\"password\":\"123456\"}'));
  UserModelStruct get userData => _userData;
  set userData(UserModelStruct value) {
    _userData = value;
    prefs.setString('ff_userData', value.serialize());
  }

  void updateUserDataStruct(Function(UserModelStruct) updateFn) {
    updateFn(_userData);
    prefs.setString('ff_userData', _userData.serialize());
  }

  List<String> _searchList = [];
  List<String> get searchList => _searchList;
  set searchList(List<String> value) {
    _searchList = value;
    prefs.setStringList('ff_searchList', value);
  }

  void addToSearchList(String value) {
    searchList.add(value);
    prefs.setStringList('ff_searchList', _searchList);
  }

  void removeFromSearchList(String value) {
    searchList.remove(value);
    prefs.setStringList('ff_searchList', _searchList);
  }

  void removeAtIndexFromSearchList(int index) {
    searchList.removeAt(index);
    prefs.setStringList('ff_searchList', _searchList);
  }

  void updateSearchListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    searchList[index] = updateFn(_searchList[index]);
    prefs.setStringList('ff_searchList', _searchList);
  }

  void insertAtIndexInSearchList(int index, String value) {
    searchList.insert(index, value);
    prefs.setStringList('ff_searchList', _searchList);
  }

  List<MyGroundModelStruct> _myGroundsList = [
    MyGroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"images\":\"[\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/9d3vuwyvx3cy/g1.png\\\"]\",\"name\":\"Main ground\",\"time\":\"3 Hour\"}')),
    MyGroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"images\":\"[\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/e7q90wmg0pbk/g2.png\\\"]\",\"name\":\"Futsal Ground\",\"time\":\"1 Hour\"}')),
    MyGroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"images\":\"[\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/mpuxgvluq8fg/g3.png\\\"]\",\"name\":\"Tenis ground\",\"time\":\"2 Hour\"}')),
    MyGroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"images\":\"[\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/eqh0ei5z3wew/g4.png\\\"]\",\"name\":\"Football ground\",\"time\":\"4 Hour\"}'))
  ];
  List<MyGroundModelStruct> get myGroundsList => _myGroundsList;
  set myGroundsList(List<MyGroundModelStruct> value) {
    _myGroundsList = value;
  }

  void addToMyGroundsList(MyGroundModelStruct value) {
    myGroundsList.add(value);
  }

  void removeFromMyGroundsList(MyGroundModelStruct value) {
    myGroundsList.remove(value);
  }

  void removeAtIndexFromMyGroundsList(int index) {
    myGroundsList.removeAt(index);
  }

  void updateMyGroundsListAtIndex(
    int index,
    MyGroundModelStruct Function(MyGroundModelStruct) updateFn,
  ) {
    myGroundsList[index] = updateFn(_myGroundsList[index]);
  }

  void insertAtIndexInMyGroundsList(int index, MyGroundModelStruct value) {
    myGroundsList.insert(index, value);
  }

  String _groundPhone = '';
  String get groundPhone => _groundPhone;
  set groundPhone(String value) {
    _groundPhone = value;
  }

  String _groundCountryCode = '';
  String get groundCountryCode => _groundCountryCode;
  set groundCountryCode(String value) {
    _groundCountryCode = value;
  }

  bool _isPhoneDone = false;
  bool get isPhoneDone => _isPhoneDone;
  set isPhoneDone(bool value) {
    _isPhoneDone = value;
  }

  List<HistoryModleStruct> _historyUpcomingList = [
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/eq9cwvvtyj8p/hu1.png\",\"name\":\"Since ground hocky\",\"address\":\"Greece\",\"date\":\"15 June, Monday\",\"price\":\"\$10.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/l5qwct6yeszj/hu2.png\",\"name\":\"Boys and girls at park\",\"address\":\"Agrasen institute\",\"date\":\"20 June, Friday \",\"price\":\"\$15.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/2624s8tfyan0/hu3.png\",\"name\":\"Shot smiley girl jumping rope\",\"address\":\"Shot smile\",\"date\":\"March 13, 2014\",\"price\":\"\$20.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/2624s8tfyan0/hu3.png\",\"name\":\"Symbols ground \",\"address\":\"Bangalore\",\"date\":\"25 June, Wednesday\",\"price\":\"\$30.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/mtpag5vv2wy5/hu5.png\",\"name\":\"Since ground hocky\",\"address\":\"Greece\",\"date\":\"25 July, Thursday \",\"price\":\"\$40.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/xlz8u78qybsq/hu6.png\",\"name\":\"Special ground\",\"address\":\"Fairfield\",\"date\":\"14 September, 1:00 PM \",\"price\":\"\$50.00\"}'))
  ];
  List<HistoryModleStruct> get historyUpcomingList => _historyUpcomingList;
  set historyUpcomingList(List<HistoryModleStruct> value) {
    _historyUpcomingList = value;
  }

  void addToHistoryUpcomingList(HistoryModleStruct value) {
    historyUpcomingList.add(value);
  }

  void removeFromHistoryUpcomingList(HistoryModleStruct value) {
    historyUpcomingList.remove(value);
  }

  void removeAtIndexFromHistoryUpcomingList(int index) {
    historyUpcomingList.removeAt(index);
  }

  void updateHistoryUpcomingListAtIndex(
    int index,
    HistoryModleStruct Function(HistoryModleStruct) updateFn,
  ) {
    historyUpcomingList[index] = updateFn(_historyUpcomingList[index]);
  }

  void insertAtIndexInHistoryUpcomingList(int index, HistoryModleStruct value) {
    historyUpcomingList.insert(index, value);
  }

  List<HistoryModleStruct> _historyComplatedList = [
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/vy8slc41f21u/hc1.png\",\"name\":\"Symbols ground\",\"address\":\"Bangalore\",\"date\":\"November 7, 2017\",\"price\":\"\$10.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/ac9djha31wsa/hc2.png\",\"name\":\"Vollyball ground\",\"address\":\"Central\",\"date\":\"20 June, Friday \",\"price\":\"\$15.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/0233tx6d70ci/hc3.png\",\"name\":\"Cricket ground\",\"address\":\"Haiti\",\"date\":\"25 June, Wednesday\",\"price\":\"\$20.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/q41em8gntmpf/hc4.png\",\"name\":\"Football ground\",\"address\":\"Bangalore\",\"date\":\"25 June, Wednesday\",\"price\":\"\$30.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/u5askmyt2th1/hc5.png\",\"name\":\"Since ground hocky\",\"address\":\"Greece\",\"date\":\"25 July, Thursday \",\"price\":\"\$40.00\"}')),
    HistoryModleStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/blydevrja02r/hc6.png\",\"name\":\"Special ground\",\"address\":\"Fairfield\",\"date\":\"14 September, 1:00 PM \",\"price\":\"\$50.00\"}'))
  ];
  List<HistoryModleStruct> get historyComplatedList => _historyComplatedList;
  set historyComplatedList(List<HistoryModleStruct> value) {
    _historyComplatedList = value;
  }

  void addToHistoryComplatedList(HistoryModleStruct value) {
    historyComplatedList.add(value);
  }

  void removeFromHistoryComplatedList(HistoryModleStruct value) {
    historyComplatedList.remove(value);
  }

  void removeAtIndexFromHistoryComplatedList(int index) {
    historyComplatedList.removeAt(index);
  }

  void updateHistoryComplatedListAtIndex(
    int index,
    HistoryModleStruct Function(HistoryModleStruct) updateFn,
  ) {
    historyComplatedList[index] = updateFn(_historyComplatedList[index]);
  }

  void insertAtIndexInHistoryComplatedList(
      int index, HistoryModleStruct value) {
    historyComplatedList.insert(index, value);
  }

  List<EventModelStruct> _eventsList = [
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/bgrrksmtu577/e1.png\",\"name\":\"Football tournament 2023\",\"registration\":\"Registration 15 May\"}')),
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/ynes7fc6tx25/e2.png\",\"name\":\"Cricket tournament 2021\",\"registration\":\"Registration 15 August\"}')),
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/kvbwipz9351t/e3.png\",\"name\":\"Vollyball tournament 2023\",\"registration\":\"Registration 15 May\"}')),
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/1ylzflppue7f/e4.png\",\"name\":\"Tenis tournament 2023\",\"registration\":\"Registration 15 May\"}')),
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/qflke1xeoi0v/e5.png\",\"name\":\"Hocky tournament 2023\",\"registration\":\"Registration 15 May\"}')),
    EventModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/w406ntq4p3n1/e6.png\",\"name\":\"Football tournament 2023\",\"registration\":\"Registration 15 May\"}'))
  ];
  List<EventModelStruct> get eventsList => _eventsList;
  set eventsList(List<EventModelStruct> value) {
    _eventsList = value;
  }

  void addToEventsList(EventModelStruct value) {
    eventsList.add(value);
  }

  void removeFromEventsList(EventModelStruct value) {
    eventsList.remove(value);
  }

  void removeAtIndexFromEventsList(int index) {
    eventsList.removeAt(index);
  }

  void updateEventsListAtIndex(
    int index,
    EventModelStruct Function(EventModelStruct) updateFn,
  ) {
    eventsList[index] = updateFn(_eventsList[index]);
  }

  void insertAtIndexInEventsList(int index, EventModelStruct value) {
    eventsList.insert(index, value);
  }

  List<CategorieModelStruct> _categoriesList = [
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/fpj5e7u3qyn7/cat1.svg\",\"name\":\"Foot ball\",\"color\":\"#fff6e8\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/5rc46gmkcj6h/cat2.svg\",\"name\":\"Tenis\",\"color\":\"#e9f6e0\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/pato1qotlb89/cat3.svg\",\"name\":\"Basket ball\",\"color\":\"#faeee3\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/pfu7iovfrbj6/cat4.svg\",\"name\":\"Volly ball\",\"color\":\"#e7f1fa\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/ggfvxualq9vz/cat5.svg\",\"name\":\"Cricket\",\"color\":\"#ffe8e8\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/xsa0r1cjf9a1/cat6.svg\",\"name\":\"kabaddi\",\"color\":\"#f3e1dc\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/s9s4p9gf9a7v/cat7.svg\",\"name\":\"Badminton\",\"color\":\"#e7faff\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/hwf0o40d1o6q/cat8.svg\",\"name\":\"Golf\",\"color\":\"#e9f2ff\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/4hfn7ysy0dly/cat9.svg\",\"name\":\"Archery\",\"color\":\"#dfddf5\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/e1tuitdejm8d/cat10.svg\",\"name\":\"Baseball\",\"color\":\"#f8e8e5\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/jfpw92hku00e/cat11.svg\",\"name\":\"Biathlon\",\"color\":\"#ddeffe\"}')),
    CategorieModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/de5u3mbsgke9/cat12.svg\",\"name\":\"Shooting \",\"color\":\"#f9dfdd\"}'))
  ];
  List<CategorieModelStruct> get categoriesList => _categoriesList;
  set categoriesList(List<CategorieModelStruct> value) {
    _categoriesList = value;
  }

  void addToCategoriesList(CategorieModelStruct value) {
    categoriesList.add(value);
  }

  void removeFromCategoriesList(CategorieModelStruct value) {
    categoriesList.remove(value);
  }

  void removeAtIndexFromCategoriesList(int index) {
    categoriesList.removeAt(index);
  }

  void updateCategoriesListAtIndex(
    int index,
    CategorieModelStruct Function(CategorieModelStruct) updateFn,
  ) {
    categoriesList[index] = updateFn(_categoriesList[index]);
  }

  void insertAtIndexInCategoriesList(int index, CategorieModelStruct value) {
    categoriesList.insert(index, value);
  }

  List<GroundModelStruct> _categoriesOpenList = [
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/w7igk7ak2q31/cat_open_1.png\",\"name\":\"Supports on either side of the goal.\",\"address\":\"Agrasen institute\",\"km\":\"8 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/aj7vtsvjsy7q/cat_open_2.png\",\"name\":\"Which is india\'s no 1 football ground\",\"address\":\"The Walt Disney Company\",\"km\":\"9 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/zdl8kfht730i/cat_open_3.png\",\"name\":\"Dalhousie ac, traders club and Naval Volunt.\",\"address\":\"General Electric\",\"km\":\"10 KM\",\"categoriesList\":\"[]\"}'))
  ];
  List<GroundModelStruct> get categoriesOpenList => _categoriesOpenList;
  set categoriesOpenList(List<GroundModelStruct> value) {
    _categoriesOpenList = value;
  }

  void addToCategoriesOpenList(GroundModelStruct value) {
    categoriesOpenList.add(value);
  }

  void removeFromCategoriesOpenList(GroundModelStruct value) {
    categoriesOpenList.remove(value);
  }

  void removeAtIndexFromCategoriesOpenList(int index) {
    categoriesOpenList.removeAt(index);
  }

  void updateCategoriesOpenListAtIndex(
    int index,
    GroundModelStruct Function(GroundModelStruct) updateFn,
  ) {
    categoriesOpenList[index] = updateFn(_categoriesOpenList[index]);
  }

  void insertAtIndexInCategoriesOpenList(int index, GroundModelStruct value) {
    categoriesOpenList.insert(index, value);
  }

  List<GroundModelStruct> _searchResultList = [
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/xnfsf6447ehp/sr1.png\",\"name\":\"Stadium with a lot of seats sky.\",\"address\":\"Agrasen institute\",\"km\":\"8 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/0wp3e5ez3mg4/sr2.png\",\"name\":\"Stadium in lights and flashes, fost\",\"address\":\"Shot smiley girl jumping rope\",\"km\":\"9 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/iiugr3ljv4e8/sr3.png\",\"name\":\"Soccer cricket stadium at night 3d render\",\"address\":\"General Electric\",\"km\":\"10 KM\",\"categoriesList\":\"[]\"}'))
  ];
  List<GroundModelStruct> get searchResultList => _searchResultList;
  set searchResultList(List<GroundModelStruct> value) {
    _searchResultList = value;
  }

  void addToSearchResultList(GroundModelStruct value) {
    searchResultList.add(value);
  }

  void removeFromSearchResultList(GroundModelStruct value) {
    searchResultList.remove(value);
  }

  void removeAtIndexFromSearchResultList(int index) {
    searchResultList.removeAt(index);
  }

  void updateSearchResultListAtIndex(
    int index,
    GroundModelStruct Function(GroundModelStruct) updateFn,
  ) {
    searchResultList[index] = updateFn(_searchResultList[index]);
  }

  void insertAtIndexInSearchResultList(int index, GroundModelStruct value) {
    searchResultList.insert(index, value);
  }

  List<GroundModelStruct> _popularGroundList = [
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/e551mmtpwjrd/pg1.png\",\"name\":\"Hover ground\",\"address\":\"Fairfield\",\"km\":\"\",\"categoriesList\":\"[\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/fpj5e7u3qyn7/cat1.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/pfu7iovfrbj6/cat4.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/xsa0r1cjf9a1/cat6.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\"]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/mxth0eqjkkla/pg2.png\",\"name\":\"Sport ground\",\"address\":\"Banglore\",\"km\":\"\",\"categoriesList\":\"[\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/s9s4p9gf9a7v/cat7.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/hwf0o40d1o6q/cat8.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/e1tuitdejm8d/cat10.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\"]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/wmffmuuv8w9x/pg3.png\",\"name\":\"Futsal ground\",\"address\":\"Fairfield\",\"km\":\"\",\"categoriesList\":\"[\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/de5u3mbsgke9/cat12.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/5rc46gmkcj6h/cat2.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/pato1qotlb89/cat3.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\"]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/7jtixv5w71ao/pg4.png\",\"name\":\"Unique blend each\",\"address\":\"Viet nam\",\"km\":\"\",\"categoriesList\":\"[\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/ggfvxualq9vz/cat5.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/4hfn7ysy0dly/cat9.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\",\\\"{\\\\\\\"image\\\\\\\":\\\\\\\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/fpj5e7u3qyn7/cat1.svg\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Hello World\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"#0000\\\\\\\"}\\\"]\"}'))
  ];
  List<GroundModelStruct> get popularGroundList => _popularGroundList;
  set popularGroundList(List<GroundModelStruct> value) {
    _popularGroundList = value;
  }

  void addToPopularGroundList(GroundModelStruct value) {
    popularGroundList.add(value);
  }

  void removeFromPopularGroundList(GroundModelStruct value) {
    popularGroundList.remove(value);
  }

  void removeAtIndexFromPopularGroundList(int index) {
    popularGroundList.removeAt(index);
  }

  void updatePopularGroundListAtIndex(
    int index,
    GroundModelStruct Function(GroundModelStruct) updateFn,
  ) {
    popularGroundList[index] = updateFn(_popularGroundList[index]);
  }

  void insertAtIndexInPopularGroundList(int index, GroundModelStruct value) {
    popularGroundList.insert(index, value);
  }

  List<GroundModelStruct> _nearbyYouGroundList = [
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/akobrspq3m4i/ny1.png\",\"name\":\"Stadium in lights and flashes, fosts\",\"address\":\"Shot smiley girl jumping rope\",\"km\":\"8 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/2ibt7maquzh0/ny2.png\",\"name\":\"Stadium with a lot of seats sky.\",\"address\":\"Agrasen institute\",\"km\":\"9 KM\",\"categoriesList\":\"[]\"}')),
    GroundModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/dgagja67iyhe/ny3.png\",\"name\":\"Cricket world cup trophy generative\",\"address\":\"Viet nam\",\"km\":\"10 KM\",\"categoriesList\":\"[]\"}'))
  ];
  List<GroundModelStruct> get nearbyYouGroundList => _nearbyYouGroundList;
  set nearbyYouGroundList(List<GroundModelStruct> value) {
    _nearbyYouGroundList = value;
  }

  void addToNearbyYouGroundList(GroundModelStruct value) {
    nearbyYouGroundList.add(value);
  }

  void removeFromNearbyYouGroundList(GroundModelStruct value) {
    nearbyYouGroundList.remove(value);
  }

  void removeAtIndexFromNearbyYouGroundList(int index) {
    nearbyYouGroundList.removeAt(index);
  }

  void updateNearbyYouGroundListAtIndex(
    int index,
    GroundModelStruct Function(GroundModelStruct) updateFn,
  ) {
    nearbyYouGroundList[index] = updateFn(_nearbyYouGroundList[index]);
  }

  void insertAtIndexInNearbyYouGroundList(int index, GroundModelStruct value) {
    nearbyYouGroundList.insert(index, value);
  }

  List<NotificationsModelStruct> _notificationsList = [
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"Piece of land, at school or in a public area.\",\"time\":\"14 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"Seven-year-old boy playing in playground.\",\"time\":\"16 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"A playground, playpark, or play area place.\",\"time\":\"18 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"A boy that is playing in the  is actually.\",\"time\":\"20 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"Merriam-Webster.com Merriam-Webster.\",\"time\":\"22 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"Whatever and beneficial to kids\' physical.\",\"time\":\"30 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"This is what we call the gerund form.\",\"time\":\"40 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"Features four teams competing in casual.\",\"time\":\"50 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"They may also be items of indo American.\",\"time\":\"55 Min\"}')),
    NotificationsModelStruct.fromSerializableMap(jsonDecode(
        '{\"message\":\"A boy that is playing in the  is actually.\",\"time\":\"20 Min\"}'))
  ];
  List<NotificationsModelStruct> get notificationsList => _notificationsList;
  set notificationsList(List<NotificationsModelStruct> value) {
    _notificationsList = value;
  }

  void addToNotificationsList(NotificationsModelStruct value) {
    notificationsList.add(value);
  }

  void removeFromNotificationsList(NotificationsModelStruct value) {
    notificationsList.remove(value);
  }

  void removeAtIndexFromNotificationsList(int index) {
    notificationsList.removeAt(index);
  }

  void updateNotificationsListAtIndex(
    int index,
    NotificationsModelStruct Function(NotificationsModelStruct) updateFn,
  ) {
    notificationsList[index] = updateFn(_notificationsList[index]);
  }

  void insertAtIndexInNotificationsList(
      int index, NotificationsModelStruct value) {
    notificationsList.insert(index, value);
  }

  List<ReviewModelStruct> _reviewsList = [
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/ljjas8asf810/r1.png\",\"name\":\"Floyd Miles\",\"time\":\"2min ago\",\"rating\":\"3.0\",\"review\":\"Qorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam eu turpis molestie, dictum est a, mattis tellus.\"}')),
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/j0l507ms3dlm/r2.png\",\"name\":\"Wade Warren\",\"time\":\"20min ago\",\"rating\":\"4.0\",\"review\":\"QIt is a long established fact that a reader will be distracted by the readable content of a page.\"}')),
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://picsum.photos/seed/167/600\",\"name\":\"Brooklyn Simmons\",\"time\":\"30min ago\",\"rating\":\"4.5\",\"review\":\"There are many variations of passages of Lorem Ipsum available, but the majority have suffered.\"}')),
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/embhlfc26l72/r4.png\",\"name\":\"Dianne Russell\",\"time\":\"40min ago\",\"rating\":\"4.0\",\"review\":\"All the Lorem Ipsum generators on the Internet tend to on the Internet. It uses a dictionary.\"}')),
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/z08xv0w1c3bp/r5.png\",\"name\":\"Marvin McKinney\",\"time\":\"50min ago\",\"rating\":\"3.5\",\"review\":\"It uses a dictionary of over 200 Latin words, combined with a handful.\"}')),
    ReviewModelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/playground-booking-app-2aj7gg/assets/6hwltpchhr3p/r6.png\",\"name\":\"Albert Flores\",\"time\":\"56min ago\",\"rating\":\"4.0\",\"review\":\"Qorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam eu turpis molestie, dictum est a, mattis tellus.\"}'))
  ];
  List<ReviewModelStruct> get reviewsList => _reviewsList;
  set reviewsList(List<ReviewModelStruct> value) {
    _reviewsList = value;
  }

  void addToReviewsList(ReviewModelStruct value) {
    reviewsList.add(value);
  }

  void removeFromReviewsList(ReviewModelStruct value) {
    reviewsList.remove(value);
  }

  void removeAtIndexFromReviewsList(int index) {
    reviewsList.removeAt(index);
  }

  void updateReviewsListAtIndex(
    int index,
    ReviewModelStruct Function(ReviewModelStruct) updateFn,
  ) {
    reviewsList[index] = updateFn(_reviewsList[index]);
  }

  void insertAtIndexInReviewsList(int index, ReviewModelStruct value) {
    reviewsList.insert(index, value);
  }

  bool _notification = false;
  bool get notification => _notification;
  set notification(bool value) {
    _notification = value;
    prefs.setBool('ff_notification', value);
  }

  bool _messages = false;
  bool get messages => _messages;
  set messages(bool value) {
    _messages = value;
    prefs.setBool('ff_messages', value);
  }

  bool _face = false;
  bool get face => _face;
  set face(bool value) {
    _face = value;
    prefs.setBool('ff_face', value);
  }

  bool _darkMode = false;
  bool get darkMode => _darkMode;
  set darkMode(bool value) {
    _darkMode = value;
    prefs.setBool('ff_darkMode', value);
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
