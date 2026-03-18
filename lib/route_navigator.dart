import 'package:dekorin_app/add_event_page.dart';
import 'package:dekorin_app/detail_event_page.dart';
import 'package:dekorin_app/home_page.dart';
import 'package:dekorin_app/schedule_page.dart';
import 'package:flutter/material.dart';

class RouteNavigator {
  static void homeScreen(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
  }

  static void addEventPage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => AddEventPage()));
  }

  static void schedulePage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => SchedulePage()));
  }

  static void detailEventPage(BuildContext context, Map<String, dynamic> event) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailEventPage(event: event)));
  }
}
