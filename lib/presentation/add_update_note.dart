import 'package:flutter/material.dart';
import 'package:sqlite_g3/db/curd.dart';
import 'package:sqlite_g3/model/note.dart';
import 'package:sqlite_g3/presentation/widgets/color_bottom_bar.dart';
import 'package:sqlite_g3/presentation/widgets/common_app_bar.dart';
import 'package:sqlite_g3/presentation/widgets/common_text_field.dart';
import 'package:sqlite_g3/resources/app_icon.dart';
import 'package:sqlite_g3/ui_model/app_bar_action.dart';
import 'package:sqlite_g3/utils/date_time_manger.dart';

class AddUpdateNote extends StatefulWidget {
  const AddUpdateNote({super.key, this.updateNote});

  final Note? updateNote;

  @override
  State<AddUpdateNote> createState() => _AddUpdateNoteState();
}

class _AddUpdateNoteState extends State<AddUpdateNote> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if(widget.updateNote!= null){
      _titleController.text = widget.updateNote!.title;
      _contentController.text = widget.updateNote!.content;
    }
    super.initState();
  }

  @override
  void dispose() {
    _contentController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(bottomNavigationBar: ColorBottomBar(),
      appBar: CommonAppBar(
        isBackButtonVisible: true,
        actions: [
          AppBarAction(icon: AppIcon.colorBtn, onPressed: () {}),
          AppBarAction(
            icon: AppIcon.saveBtn,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                if (widget.updateNote == null) {
                  //insert
                  _saveNote(
                    Note(
                      title: _titleController.text,
                      content: _contentController.text,
                      date: DateTimeManager.getCurrentDateTime(),
                    ),
                  );
                } else {
                  //update
                  Note? newUpdateNote = widget.updateNote?.copyWith(
                    title: _titleController.text,
                    content: _contentController.text,
                    updatedDate: DateTimeManager.getCurrentDateTime(),
                  );
                  _updateNote(newUpdateNote);
                }
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(27.0),
            child: Column(
              children: [
                CommonTextField(
                  controller: _titleController,
                  isTitle: true,
                  hintText: 'Note Title',
                  fieldName: 'Note Title',
                ),
                SizedBox(height: 30),
                CommonTextField(
                  controller: _contentController,
                  isTitle: false,
                  hintText: 'Note Content',
                  fieldName: 'Note Content',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveNote(Note note) {
    Curd.instance.insertNewNote(note);
    Navigator.pop(context);
  }

  void _updateNote(Note? newUpdateNote) {
    Curd.instance.updateNote(newUpdateNote!);
    Navigator.pop(context);
  }
}
