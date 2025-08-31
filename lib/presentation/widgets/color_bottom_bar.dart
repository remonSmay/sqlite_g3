import 'package:flutter/material.dart';
import 'package:sqlite_g3/ui_model/constants.dart';

class ColorBottomBar extends StatefulWidget {
  const ColorBottomBar({super.key});

  @override
  State<ColorBottomBar> createState() => _ColorBottomBarState();
}

class _ColorBottomBarState extends State<ColorBottomBar> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 27.0),
      height: kToolbarHeight * 2,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) =>
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.only(bottom: 20),
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors[index],
                ),
                child: Visibility(visible:selectedIndex == index,child: Icon(Icons.check),),
              ),
            ),
        separatorBuilder: (context, index) => SizedBox(width: 8),
        itemCount: colors.length,
      ),
    );
  }
}
