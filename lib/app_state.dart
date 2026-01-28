import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/api_requests/api_manager.dart';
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
      _paymentno = prefs.getInt('ff_paymentno') ?? _paymentno;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  int _id = 0;
  int get id => _id;
  set id(int value) {
    _id = value;
  }

  String _full = '';
  String get full => _full;
  set full(String value) {
    _full = value;
  }

  int _amount = 0;
  int get amount => _amount;
  set amount(int value) {
    _amount = value;
  }

  int _paymentno = 0;
  int get paymentno => _paymentno;
  set paymentno(int value) {
    _paymentno = value;
    prefs.setInt('ff_paymentno', value);
  }

  int _choices = 0;
  int get choices => _choices;
  set choices(int value) {
    _choices = value;
  }

  DateTime? _issue;
  DateTime? get issue => _issue;
  set issue(DateTime? value) {
    _issue = value;
  }

  DateTime? _expiration;
  DateTime? get expiration => _expiration;
  set expiration(DateTime? value) {
    _expiration = value;
  }

  DateTime? _expirationdate;
  DateTime? get expirationdate => _expirationdate;
  set expirationdate(DateTime? value) {
    _expirationdate = value;
  }

  String _userinput = '';
  String get userinput => _userinput;
  set userinput(String value) {
    _userinput = value;
  }

  bool _search = false;
  bool get search => _search;
  set search(bool value) {
    _search = value;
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
