import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_stud_app/auth/login_screen.dart';
import 'package:firebase_stud_app/home_screen/add_student_details.dart';
import 'package:firebase_stud_app/home_screen/student_complete_details.dart';
import 'package:firebase_stud_app/utils/utils.dart';
import 'package:flutter/material.dart';

class StudentsList extends StatefulWidget {
  const StudentsList({super.key});

  @override
  State<StudentsList> createState() => _StudentsListState();
}

class _StudentsListState extends State<StudentsList> {
  String limitWords(String text, {int maxWords = 10}) {
    final words = text.trim().split(RegExp(r'\s+'));
    return words.length <= maxWords
        ? text
        : '${words.take(maxWords).join(' ')} ...........';
  }

  final dataref = FirebaseFirestore.instance.collection("details").snapshots();
  final _auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 32, 25),
      floatingActionButton: FloatingActionButton(
        elevation: 50,
        shape: CircleBorder(),
        backgroundColor: Colors.brown,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddStudentDetails()),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      appBar: AppBar(
        title: Text("Students List ", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 52, 32, 25),
        toolbarHeight: 70,
        actions: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  _auth
                      .signOut()
                      .then((onValue) {
                        Utils().tostmessage("Logout Success", true);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      })
                      .onError((error, stackTrace) {
                        Utils().tostmessage(error.toString(), true);
                      });
                },
                child: Icon(Icons.exit_to_app, color: Colors.white),
              ),
              SizedBox(width: 20),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: dataref,
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                // 2️⃣ Error
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      "Some error occurred",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                // 3️⃣ No data
                if (!snapshot.hasData) {
                  return Center(
                    child: Text(
                      "No data found",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                final docs = snapshot.data!.docs;

               
                if (docs.isEmpty) {
                  return Center(
                    child: Text(
                      "No records available",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    int listnum = index;
                    String result = snapshot.data!.docs[index].get('result');
                    String regnum = snapshot.data!.docs[index].id;

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => StudentCompleteDetails(
                                    index: listnum,
                                    regnumber: regnum,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.brown,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 10),
                                  CircleAvatar(
                                    backgroundColor: Colors.blue,
                                    radius: 30,
                                    child: Icon(
                                      Icons.person_2_outlined,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Expanded(
                                    child: Text(
                                      limitWords(data['name'] ?? ''),
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  SizedBox(width: 100),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      height: double.infinity,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: result == 'pass'
                                            ? Colors.green
                                            : Colors.red,
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.3,
                                            ), // shadow color
                                            blurRadius: 10, // softness
                                            spreadRadius: 5, // size
                                            offset: Offset(
                                              0,
                                              5,
                                            ), // position (x, y)
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text(
                                          snapshot.data!.docs[index].get(
                                            'result',
                                          ),
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
