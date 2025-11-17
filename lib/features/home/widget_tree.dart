import 'package:flutter/material.dart';
import 'package:samu_lite/data/notifers.dart';
import 'package:samu_lite/features/home/home_page.dart';
import 'package:samu_lite/features/home/products_page.dart';
import 'package:samu_lite/features/home/profile_page.dart';
import 'package:samu_lite/features/home/settings_page.dart';
import 'package:samu_lite/widgets/navbar_widget.dart';


List <Widget> pages = [
HomePage(),
  ProductsPage(),
  SettingsPage(),
  ProfilePage()

];


class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: NavBar(),
      body:ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, value, child) {
          return pages.elementAt(value);
        }
      )
    );
  }
}