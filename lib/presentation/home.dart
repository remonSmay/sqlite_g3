import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sqlite_g3/presentation/add_update_note.dart';
import 'package:sqlite_g3/presentation/widgets/common_app_bar.dart';
import 'package:sqlite_g3/presentation/widgets/notes_view.dart';
import 'package:sqlite_g3/resources/app_color.dart';
import 'package:sqlite_g3/resources/app_icon.dart';
import 'package:sqlite_g3/ui_model/app_bar_action.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Notes',
        actions: [
          AppBarAction(icon: AppIcon.searchBtn, onPressed: () {}),
          AppBarAction(icon: AppIcon.infoBtn, onPressed: () {}),
        ],
      ),body: NotesView(),
      floatingActionButton: FloatingActionButton(mini: false,
        onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => AddUpdateNote()));
        },
        backgroundColor: AppColor.blackColor,elevation: 1,
        shape: CircleBorder(),
        child: SvgPicture.asset(AppIcon.addBtn),
      ),
    );
  }
}
