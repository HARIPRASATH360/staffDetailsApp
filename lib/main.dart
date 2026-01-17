import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

void main() {
  runApp(myStaffDetailsApp());
}

class myStaffDetailsApp extends StatefulWidget {
  @override
  State<myStaffDetailsApp> createState() => _myStaffDetailsAppState();
}

class _myStaffDetailsAppState extends State<myStaffDetailsApp> {
  List dataList = [];
  Future<void> dataCatch() async {
    final addDetails =
        await http.get(Uri.parse("https://retoolapi.dev/laG0fq/data"));
    setState(() {
      dataList = jsonDecode(addDetails.body);
    });
  }

  @override
  void initState() {
    super.initState();
    dataCatch();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Color(0xffff3048),
          title: Text(
            "Staff Details",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        body: ListView.builder(
            itemCount: dataList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  width: double.infinity,
                  height: 100,
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image:
                                        NetworkImage(dataList[index]["image"]),
                                    fit: BoxFit.cover)),
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // staff user name
                            Text(
                              dataList[index]["full name"],
                              style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),

                            // staff mail id
                            Text(
                              dataList[index]["email"],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                              ),
                            ),
                            // staff mobile number
                            Text(
                              dataList[index]["mobile number"],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                              ),
                            ),
                            // staff salary amount
                            Text(
                              dataList[index]["salary"],
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
      ),
    );
  }
}
