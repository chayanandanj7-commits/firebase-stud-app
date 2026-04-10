import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_stud_app/utils/utils.dart';
import 'package:firebase_stud_app/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddStudentDetails extends StatefulWidget {
  const AddStudentDetails({super.key});

  @override
  State<AddStudentDetails> createState() => _AddStudentDetailsState();
}

class _AddStudentDetailsState extends State<AddStudentDetails> {
  final dataref = FirebaseFirestore.instance.collection("details");
  final _formkey = GlobalKey<FormState>();
  bool loading = false;
  TextEditingController regnumber = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController kan = TextEditingController();
  TextEditingController eng = TextEditingController();
  TextEditingController ai = TextEditingController();
  TextEditingController ml = TextEditingController();
  TextEditingController py = TextEditingController();
  TextEditingController cn = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 32, 25),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 52, 32, 25),
        title: Text(
          "Add Students Details ",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        toolbarHeight: 70,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  height: 900,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.brown,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 50),
                        CircleAvatar(
                          backgroundColor: Colors.blue,
                          radius: 60,
                          child: Icon(
                            Icons.person_2_outlined,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),

                        Row(
                          children: [
                            Text(
                              "Enter register number  :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: TextFormField(
                                style: TextStyle(color: Colors.white),
                                controller: regnumber,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Enter student name";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.white),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  filled: true,
                                  fillColor: const Color.fromARGB(
                                    255,
                                    52,
                                    32,
                                    25,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Align(
                          alignment: AlignmentGeometry.centerLeft,
                          child: Row(
                            children: [
                              Text(
                                "Enter Student Name  :  ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Expanded(
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  controller: name,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter student name";
                                    }

                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "Kannada marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 80),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: kan,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "English marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 80.0),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: eng,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "CN marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 150),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: cn,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "AI marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 150),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: ai,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "ML marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 150),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: ml,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "Python marks :  ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 100),
                                child: TextFormField(
                                  style: TextStyle(color: Colors.white),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter
                                        .digitsOnly, // only integers
                                    LengthLimitingTextInputFormatter(
                                      3,
                                    ), // max 3 digits
                                  ],
                                  controller: py,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter  Marks";
                                    }
                                    int val = int.parse(value.toString());
                                    if (val > 100) {
                                      return "Invalid marks";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    filled: true,
                                    fillColor: const Color.fromARGB(
                                      255,
                                      52,
                                      32,
                                      25,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        RoundedButton(
                          loading: loading,
                          onTap: () {
                            if (_formkey.currentState!.validate()) {
                              setState(() {
                                loading = true;
                              });
                              int kanmarks = int.parse(kan.text);
                              int engmarks = int.parse(kan.text);
                              int cnmarks = int.parse(kan.text);
                              int aimarks = int.parse(kan.text);
                              int pymarks = int.parse(kan.text);
                              int mlmarks = int.parse(kan.text);
                              int totalmarks =
                                  kanmarks +
                                  engmarks +
                                  cnmarks +
                                  aimarks +
                                  pymarks +
                                  mlmarks;
                              String result = "";
                              bool what = false;

                              if (kanmarks > 30 &&
                                  engmarks > 30 &&
                                  cnmarks > 30 &&
                                  aimarks > 30 &&
                                  pymarks > 30 &&
                                  mlmarks > 15) {
                                what = true;
                              } else {
                                what = false;
                              }
                              debugPrint(what.toString());
                              if (what) {
                                result = 'pass';
                              } else {
                                result = 'fail';
                              }

                              dataref
                                  .doc(regnumber.text)
                                  .set({
                                    'name': name.text,
                                    'kannada marks': kan.text,
                                    'english marks': eng.text,
                                    'ai marks': ai.text,
                                    'ml marks': ml.text,
                                    'py marks': py.text,
                                    'cn marks': cn.text,
                                    'result': result,
                                    'total marks': totalmarks,
                                  })
                                  .then((onValue) {
                                    Utils().tostmessage(
                                      "Record Added successfully",
                                      true,
                                    );
                                    setState(() {
                                      loading = false;
                                    });
                                    Navigator.pop(context);
                                  })
                                  .onError((error, stackTrace) {
                                    Utils().tostmessage(error.toString(), true);
                                    setState(() {
                                      loading = false;
                                    });
                                  });
                            }
                          },
                          title: "ADD",
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
