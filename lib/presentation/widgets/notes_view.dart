import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sqlite_g3/db/curd.dart';
import 'package:sqlite_g3/model/note.dart';
import 'package:sqlite_g3/presentation/add_update_note.dart';
import 'package:sqlite_g3/resources/app_color.dart';
import 'package:sqlite_g3/resources/app_icon.dart';

class NotesView extends StatefulWidget {
  const NotesView({super.key});

  @override
  State<NotesView> createState() => _NotesViewState();
}

class _NotesViewState extends State<NotesView> {
  @override
  void initState() {
    _getAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(27.0),
      child: ValueListenableBuilder<List<Note>>(
        valueListenable: Curd.instance.notesNotifier,
        builder: (context, updateList, child) => ListView.separated(
          itemBuilder: (context, index) => Dismissible(
            onDismissed: (direction) {
              _deleteNote(updateList[index].id!);
            },
            direction: DismissDirection.startToEnd,
            background: Container(
              decoration: BoxDecoration(
                color: AppColor.redColor,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(AppIcon.deleteBtn),
            ),
            key: UniqueKey(),
            child: ListTile(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => AddUpdateNote(updateNote: updateList[index],)));
            },
              title: Text(updateList[index].title),
              tileColor: AppColor.lightYellowFFColor,
              contentPadding: EdgeInsets.all(8.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          separatorBuilder: (context, index) => SizedBox(height: 25),
          itemCount: updateList.length,
        ),
      ),
    );
  }

  void _getAllNotes() {
    Curd.instance.getAllNotes();
  }

  void _deleteNote(int i) {
    Curd.instance.deleteNote(i);
  }
}
