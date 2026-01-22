import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quizapp/pages/service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool music = true,
      geography = false,
      fooddrink = false,
      sciencenature = false,
      entertenment = false;
  String? question;
  String? answer;
  String? word;
  int? selectedIndex;
  List<String> option = [];
  @override
  void initState(){
    super.initState();

      fetchQuiz("music");
    }


  Future<void> fetchQuiz(String category) async {
    final response = await http.get(
      Uri.parse(
        "https://opentdb.com/api.php?amount=1&type=multiple",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final quiz = data['results'][0];
      question = quiz['question'];
      answer = quiz['correct_answer'];

      option.clear();
      option.addAll(List<String>.from(quiz['incorrect_answers']));
      option.add(answer!);
      option.shuffle();

      setState(() {
         selectedIndex=null;
      });
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: option.length!=4
       ?Center(child: CircularProgressIndicator())
          : Container(
        child: Stack(
          children: [
            // Background Image
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                "asset/images/background.jpg",
                fit: BoxFit.cover,
              ),
            ),

            // Top Categories
            Container(
              margin: EdgeInsets.only(top: 90.0, left: 20.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        // ---------------- MUSIC ----------------
                        GestureDetector(
                          onTap: ()async {

                            music = true;
                            geography = false;
                            fooddrink = false;
                            sciencenature = false;
                            entertenment = false;
                            option=[];

                            await fetchQuiz("music");
                            setState(() {});
                          },
                          child: Padding( // 👈 margin हटाकर Padding
                            padding: const EdgeInsets.only(right: 20),
                            child: Material(
                              elevation: music ? 5 : 0,
                              borderRadius: BorderRadius.circular(30),
                              clipBehavior: Clip.none, // 👈 shadow freely draw hogi
                              child: Container(
                                width: 120,
                                height: 40, // 👈 height FIX (important)
                                decoration: BoxDecoration(
                                  color: music ? Colors.orange : Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Music",
                                  style: TextStyle(
                                    color: music ? Colors.white : Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // ---------------- GEOGRAPHY ----------------
                        GestureDetector(
                          onTap: ()async {

                            music = false;
                            geography = true;
                            fooddrink = false;
                            sciencenature = false;
                            entertenment = false;
                            option=[];

                            await fetchQuiz("geography");
                            setState(() {});
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Material(
                              elevation: geography  ? 5 : 0,
                              borderRadius: BorderRadius.circular(30),
                              clipBehavior: Clip.none,
                              child: Container(
                                width: 120,
                                height: 40, // 👈 height FIX (important)
                                decoration: BoxDecoration(
                                  color: geography  ? Colors.orange : Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Geography",
                                  style: TextStyle(
                                    color: geography  ? Colors.white : Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // ---------------- FOODDRINK ----------------

                        GestureDetector(
                          onTap: ()async {

                            music = false;
                            geography = false;
                            fooddrink = true;
                            sciencenature = false;
                            entertenment = false;
                            option=[];

                            await fetchQuiz("food");
                            setState(() {});
                          },
                          child: Padding( // 👈 margin हटाकर Padding
                            padding: const EdgeInsets.only(right: 20),
                            child: Material(
                              elevation: fooddrink  ? 5 : 0,
                              borderRadius: BorderRadius.circular(30),
                              clipBehavior: Clip.none, // 👈 shadow freely draw hogi
                              child: Container(
                                width: 120,
                                height: 40, // 👈 height FIX (important)
                                decoration: BoxDecoration(
                                  color: fooddrink ? Colors.orange : Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "FoodDrink",
                                  style: TextStyle(
                                    color: fooddrink  ? Colors.white : Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // ---------------- SCIENCE NATURE ----------------
                        GestureDetector(
                          onTap: ()async {

                            music = false;
                            geography = false;
                            fooddrink = false;
                            sciencenature = true;
                            entertenment = false;
                            option=[];

                            await fetchQuiz("science");
                            setState(() {});
                          },
                          child: Padding( // 👈 margin हटाकर Padding
                            padding: const EdgeInsets.only(right: 20),
                            child: Material(
                              elevation: sciencenature  ? 5 : 0,
                              borderRadius: BorderRadius.circular(30),
                              clipBehavior: Clip.none, // 👈 shadow freely draw hogi
                              child: Container(
                                width: 120,
                                height: 40, // 👈 height FIX (important)
                                decoration: BoxDecoration(
                                  color: sciencenature ? Colors.orange : Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Science",
                                  style: TextStyle(
                                    color: sciencenature  ? Colors.white : Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // ---------------- ENTERTAINMENT ----------------
                        GestureDetector(
                          onTap: ()async {

                            music = false;
                            geography = false;
                            fooddrink = false;
                            sciencenature = false;
                            entertenment = true;
                            option=[];

                            await fetchQuiz("entertainment");
                            setState(() {});
                          },
                          child: Padding( // 👈 margin हटाकर Padding
                            padding: const EdgeInsets.only(right: 20),
                            child: Material(
                              elevation: entertenment  ? 5 : 0,
                              borderRadius: BorderRadius.circular(30),
                              clipBehavior: Clip.none, // 👈 shadow freely draw hogi
                              child: Container(
                                width: 120,
                                height: 40, // 👈 height FIX (important)
                                decoration: BoxDecoration(
                                  color:  entertenment? Colors.orange : Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Entertainment",
                                  style: TextStyle(
                                    color: entertenment ? Colors.white : Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.0),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.only(right:20),

                    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        SizedBox(height: 40.0,),
                        Container(
                          width:MediaQuery.of(context).size.width/1.3,
                          child: Text(
                            question?? "Loading question....",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 24.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(height:30.0),
                        GestureDetector(
                          onTap: (){
                            setState(() {
                              selectedIndex=0;
                            });
                          },
                          child: Container(
                            height: 60.0,
                            margin: EdgeInsets.only(left:20.0,right:20.0),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: selectedIndex==0?(option[0]==answer?Colors.green:Colors.red):Colors.white,
                                border: Border.all(color: Colors.black,width: 2.0),borderRadius: BorderRadius.circular(20)),
                            child:Center(
                              child: Text(
                                option[0].replaceAll(RegExp(r'[\[\]]'), ""),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.w500),
                              ),
                            ) ,
                          ),
                        ),
                        SizedBox(height: 30.0,),

                        GestureDetector(
                          onTap: (){
                            selectedIndex=1;
                          },
                          child: Container(
                            height: 60,
                            margin: EdgeInsets.only(left:20.0,right:20.0),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                color: selectedIndex==1?(option[1]==answer?Colors.green:Colors.red):Colors.white,
                                border: Border.all(color: Colors.black,width: 2.0),borderRadius: BorderRadius.circular(30)),
                            child:Center(
                              child: Text(
                                option[1].replaceAll(RegExp(r'[\[\]]'), ""),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.w500),
                              ),
                            ) ,
                          ),
                        ),
                        SizedBox(height: 30.0,),

                        GestureDetector(
                          onTap: (){
                            selectedIndex=2;
                          },
                          child: Container(
                            height: 60,
                            margin: EdgeInsets.only(left:20.0,right:20.0),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                 color: selectedIndex==2?(option[2]==answer?Colors.green:Colors.red):Colors.white,
                                border: Border.all(color: Colors.black,width: 2.0),borderRadius: BorderRadius.circular(30)),
                            child:Center(
                              child: Text(
                                option[2].replaceAll(RegExp(r'[\[\]]'), ""),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.w500),
                              ),
                            ) ,
                          ),
                        ),
                        SizedBox(height: 30.0,),

                        GestureDetector(
                          onTap: (){
                            selectedIndex=3;
                          },
                          child: Container(
                            height: 60,
                            margin: EdgeInsets.only(left:20.0,right:20.0),
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                color: selectedIndex==3?(option[3]==answer?Colors.green:Colors.red):Colors.white,
                                border: Border.all(color: Colors.black,width: 2.0),borderRadius: BorderRadius.circular(30)),
                            child:Center(
                              child: Text(
                                answer ?? "Loading answer...",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.w500),
                              ),
                            ) ,
                          ),
                        ),
                        SizedBox(height:30.0,),
                      ],),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}