import 'package:flutter/material.dart';
import 'text_widget.dart';
class InformationWidget extends StatelessWidget {

  final String userNameContent;
  final String ageContent;
  const InformationWidget({super.key,required this.userNameContent, required this.ageContent});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.only(left: 20, right: 15, top: 20),
        child: Card(
            child: Container(
                padding: EdgeInsets.all(15),
                child: Column(
                    children: [
                      Text("Thông tin"),
                      const SizedBox(height: 10),
                      TextWidget(labelText: "Họ và tên: ", content: userNameContent),
                      const SizedBox(height: 10),
                      TextWidget(labelText: "Tuổi: ", content: ageContent)
                    ]
                )
            )
        )
    );
  }
}
