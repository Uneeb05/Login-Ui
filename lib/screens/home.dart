import 'package:flutter/material.dart';
import 'package:login_ui/screens/signin.dart';
import 'package:login_ui/screens/singup.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child:  LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints
                          .maxHeight, // make container at least screen height
                    ),
                    child: Container(

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF8B0F2F), // Reddish Maroon
                            Color(0xFF5A0E5F),
                          ],
                          // begin: FractionalOffset(0.0,1.0),
                          // end: FractionalOffset(1.0,0.0),
                        ),
                      ),
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, right: 10),
                          child: Row(mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(
                                  Icons.more_horiz,
                                  size: 30,
                                )
                              ]),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 70),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                  width: 250,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                  ),
                                  child: Image.asset(
                                    'assets/images/gym4.png',
                                    fit: BoxFit.cover,
                                  )),
                              Container(
                                  child: Text(
                                    'Fitness Club',
                                    style: TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                              color: Colors.black,
                                              offset: Offset(3, 3),
                                              blurRadius: 5)
                                        ]),
                                  )),
                              SizedBox(
                                height: 100,
                              ),
                              Text(
                                'WellCome Back',
                                style: TextStyle(fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                    color: Colors.white),
                              ),
                              SizedBox(height: 20,),
                              Container(
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.9,
                                height: 60,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(40)),
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    side: BorderSide( // border color and width
                                      color: Colors.white,
                                      width: 1,
                                    ),),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(
                                        builder: (context) => signIn()));
                                  },
                                  child: Text('SIGN IN', style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 23,
                                      color: Colors.white),),
                                ),
                              ),
                              SizedBox(height: 20,),
                              Container(
                                height: 60,
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.9,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(40)),
                                    backgroundColor: Colors.white,
                                    // shadowColor: Colors.transparent,
                                    side: BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                    ),),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(
                                        builder: (context) => signup()));
                                  },
                                  child: Text('SIGN UP', style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 23,
                                      color: Color(  0xFF8B0F2F)),),
                                ),
                              ),
                              SizedBox(height: 70,),
                              Text('Login with Social Media', style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 23,
                                  color: Colors.white),),
                              SizedBox(height: 20,),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.facebook, size: 45,color: Colors.white,),
                                    SizedBox(width: 5,),
                                    Icon(Icons.tiktok, size: 45,color: Colors.white),
                                    SizedBox(width: 5,),


                                  ]
                              ),
                            ],

                          ),
                        ),
                      ]),
                    ),
                  ),
                );

              }
          )
      ),
        );
  }
}
