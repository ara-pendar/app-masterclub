import 'package:flutter/material.dart';

class Progressbar {
  final BuildContext context;
  final canCloseDialog;
  bool isOpen=false;
  Progressbar({required this.context,this.canCloseDialog=false});

  onLoading() {
    isOpen=true;
    showDialog(
        barrierDismissible: canCloseDialog,
        context: context,
        builder: (_) => WillPopScope(
          onWillPop: () async {
            isOpen=false;
            return true;
          },
          child: Center( // Aligns the container to center
              child: Container( // A simplified version of dialog.
                width: 100,
                height: 100,
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              )
          ),
        )
    );
  }

  dismiss(){
    if (isOpen)
      Navigator.pop(context);
  }
}