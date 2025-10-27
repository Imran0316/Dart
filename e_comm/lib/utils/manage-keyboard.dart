import 'package:flutter/material.dart';

class KeyboardUtil{
    static void hideKeyboard(BuildContext context){
        FocusScopeNode currecntFocus = FocusScope.of(context);
        if(!currecntFocus.hasPrimaryFocus){
            currecntFocus.unfocus();
        }
    }
}