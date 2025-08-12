import 'package:flutter/material.dart';
import 'package:untitled/resources/widgets/common_widget.dart';

import '../resources/widgets/information_widget.dart';

class InformationScreen extends StatelessWidget {
  final String userName;
  final String age;
  const InformationScreen({super.key,required this.userName, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Information"),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Center(
          child: InformationWidget(
              userNameContent: userName,
              ageContent: age),
        ),
      ),
    );
  }

}

