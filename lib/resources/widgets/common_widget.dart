import 'package:flutter/material.dart';

Widget confirmationButton({required onPressed, required String labelButton}){
  return ElevatedButton(
      onPressed: onPressed,
      child: Text(labelButton));
}

