import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_stud_app/home_screen/edit_student_details.dart';
import 'package:firebase_stud_app/utils/utils.dart';
import 'package:flutter/material.dart';

class StudentCompleteDetails extends StatefulWidget {
  final int index;
  final String regnumber;
  const StudentCompleteDetails({
    required this.index,
    super.key,
    required this.regnumber,
  });

  @override
  State<StudentCompleteDetails> createState() => _StudentCompleteDetailsState();
}

class _StudentCompleteDetailsState extends State<StudentCompleteDetails> {
  final dataref = FirebaseFirestore.instance.collection("details").snapshots();
  final completedata = FirebaseFirestore.instance.collection("details");
  String kanmarks = '';
  String name = '';
  String engmarks = '';
  String aimarks = '';
  String cnmarks = '';
  String pymarks = '';
  String mlmarks = '';

  String getData(QuerySnapshot snapshot, String subject) {
    kanmarks = snapshot.docs[widget.index]['kannada marks'].toString();
    name = snapshot.docs[widget.index]['name'].toString();
    engmarks = snapshot.docs[widget.index]['english marks'].toString();
    aimarks = snapshot.docs[widget.index]['ai marks'].toString();
    cnmarks = snapshot.docs[widget.index]['cn marks'].toString();
    print(cnmarks);
    pymarks = snapshot.docs[widget.index]['py marks'].toString();
    mlmarks = snapshot.docs[widget.index]['ml marks'].toString();

    return snapshot.docs[widget.index][subject].toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 32, 25),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 52, 32, 25),
        title: Text(
          " Students Details ",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        toolbarHeight: 70,
        actions: [
          PopupMenuButton(
            iconColor: const Color.fromRGBO(255, 255, 255, 1),
            color: const Color.fromARGB(255, 52, 32, 25),
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                child: ListTile(
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    completedata
                        .doc(widget.regnumber)
                        .delete()
                        .then((onValue) {
                          Utils().tostmessage(
                            "Record Deleted successfully",
                            true,
                          );
                        })
                        .onError((error, stackTrace) {
                          Utils().tostmessage(error.toString(), false);
                        });
                  },
                  trailing: Icon(Icons.delete, color: Colors.red),
                  leading: Text(
                    "Delete",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              PopupMenuItem(
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditStudentDetails(
                          regnumber: widget.regnumber,
                          aimarks: aimarks,
                          cnmarks: cnmarks,
                          mlmarks: mlmarks,
                          engmarks: engmarks,
                          kanmarks: kanmarks,
                          name: name,
                          pymarks: pymarks,
                        ),
                      ),
                    );
                  },
                  trailing: Icon(Icons.edit, color: Colors.green),
                  leading: Text("Edit", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: StreamBuilder<QuerySnapshot>(
            stream: dataref,
            builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
              return Column(
                children: [
                  SizedBox(height: 50),
                  Container(
                    height: 900,

                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.brown,

                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 50),
                        CircleAvatar(
                          radius: 60,
                          child: Icon(Icons.person, size: 60),
                        ),

                        SizedBox(height: 20),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Register Number: ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    widget.regnumber,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Student Name : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "name"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Kannada Marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "kannada marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "English Marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "english marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Artificial intelligence  Marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "ai marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Computer Networks marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "cn marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Machine Learning  Marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "ml marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Python Marks : ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),

                                  Text(
                                    getData(snapshot.data!, "py marks"),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: const Color.fromARGB(255, 52, 32, 25),
                            ),
                            child: Center(
                              child: Text(
                                "Result : pass",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
