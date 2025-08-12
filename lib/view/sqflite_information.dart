import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data_sources/information_database.dart';
import '../models/information.dart';
import '../resources/strings.dart';
class SQFliteInformation extends StatefulWidget {
  const SQFliteInformation({super.key});

  @override
  _SQFliteInformationState createState() => _SQFliteInformationState();
}

class _SQFliteInformationState extends State<SQFliteInformation> {
  final db = InformationDatabase();
  Future<List<Information>>? informationList;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchInformation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(SAVE_INFORMATION),
        centerTitle: true,
        leading: IconButton(
          onPressed: (){
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios_outlined),
        ),
      ),
      body: Container(
        height: Get.height,
        width: Get.width,
        child: FutureBuilder<List<Information>>(
            future: informationList,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(ERR_DATA_LOAD),
                );
              }
              if (!snapshot.hasData) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              List<Information> infors = snapshot.data!;
              return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: infors.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.only(top: 10,left: 15,right: 15),
                      child: Card(
                        child: Row(
                          children: [
                            Text(infors[index].user_name!),
                            const SizedBox(width: 5),
                            Text(infors[index].age!.toString())
                          ],
                        ),
                      ),
                    );
                  }
              );
            }
        ),
      ),
    );
  }

  fetchInformation(){
    informationList = db.fetchAll();

  }

}
