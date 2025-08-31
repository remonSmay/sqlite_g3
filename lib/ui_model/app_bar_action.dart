import 'package:flutter_svg/flutter_svg.dart';

class AppBarAction{
  final String icon;
  final Function()? onPressed;
  AppBarAction({required this.icon, this.onPressed});
}