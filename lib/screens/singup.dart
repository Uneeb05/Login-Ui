import 'package:flutter/material.dart';
import 'package:login_ui/screens/signin.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/local/localdp.dart';

class signup extends StatefulWidget {
  signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
   var Textedit = TextEditingController();
   final emailController = TextEditingController();
   final passController = TextEditingController();
   static const Keyname = "name";
   static const KeyEmail = "Email";
   static const Keypass = "pass";
   static const doublenum = "num";
   var namevalue = 'no save value';
   var mailvalue = 'no save value';
   var passvalue = 'No value save';
      var doublel = 'no save value';

   final _keyform = GlobalKey<FormState>();

   @override
   void initState(){
     super.initState();
     getvalue();
   }
   void getvalue()async{
     var prefs =  await SharedPreferences.getInstance();
          var getname =   prefs.getString(Keyname  );
     var getemail=   prefs.getString(KeyEmail  );
     var getpass =   prefs.getString(Keypass  );
     var getdouble =   prefs.getString(doublenum  );

         namevalue = getname ??"no save value";


      passvalue  = getpass ??' no save value';
       doublel = getdouble ?? ' no save value';
     mailvalue = getemail ??"no save value";
      setState(() {

      });


   }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
           resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  Color(0xFF8B0F2F),  // Reddish Maroon
                  Color(0xFF5A0E5F),
                ]),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 20, right: 10, left: 10),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello \nSign Up!',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 35,
                          color: Colors.white
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.more_horiz)
                    ]),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.7,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _keyform,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20, left: 20),
                            child: Text(
                              'FullName',
                              style: TextStyle(
                                  fontSize: 23, fontWeight: FontWeight.bold,color:  Color(0xFF8B0F2F), ),
                            ),
                          ),
                          Container(
                    
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20, top: 5),
                              child: TextFormField(
                                     controller: Textedit,
                                decoration: InputDecoration(
                                    suffixIcon: Icon(Icons.person),
                                    hintText: passvalue,
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color:  Color(0xFF8B0F2F),
                                      width: 2,
                                    ),
                                  ),
                                        ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Name is required";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 20),
                            child: Text(
                              'Gmail',
                              style: TextStyle(
                                  fontSize: 23, fontWeight: FontWeight.bold,color:  Color(0xFF8B0F2F), ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20, top: 5),
                              child: TextFormField(
                                controller: emailController,
                                decoration: InputDecoration(
                                    suffixIcon: Icon(Icons.person),
                                    hintText: mailvalue,
                                    hintStyle: TextStyle(fontWeight: FontWeight.w300),
                                  enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                color: Colors.grey,
                                  width: 2,
                                ),
                              ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color:  Color(0xFF8B0F2F),
                                      width: 2,
                                    ),
                                  ),
                                        ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Email is required';
                                  }
                                  if (!value.contains('@')) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                    
                      SizedBox(height: 5,),
                    
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Text('Password',
                                style: TextStyle(
                                    fontSize: 23, fontWeight: FontWeight.bold,color:  Color(0xFF8B0F2F), )),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20, top: 5),
                              child: TextFormField(
                                controller: passController,
                                  obscureText: true,
                    
                                  decoration: InputDecoration(
                                    suffixIcon: Icon(Icons.remove_red_eye),
                                    hintText: passvalue,
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color:  Color(0xFF8B0F2F),
                                      width: 2,
                                    ),
                                  ),
                                        ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Password is required';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                             SizedBox(height: 5,),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20, top: 5),
                              child: TextFormField(
                                controller: passController,
                                obscureText: true,
                    
                                decoration: InputDecoration(
                                    // suffixIcon: Icon(Icons.remove_red_eye),
                                    hintText: passvalue,
                    
                    
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color:  Color(0xFF8B0F2F),
                                      width: 2,
                                    ),
                                  ),
                                        ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please confirm your password';
                                  }
                                  if (value != passController.text) {
                                    return "Passwords do not match";
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text('Forgot Password?',style: TextStyle(color:  Color(0xFF8B0F2F),fontWeight: FontWeight.bold,fontSize: 16 ),),
                            ),
                          ),
                          SizedBox(height: 6),
                          Align(
                            alignment: Alignment.center,
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.7,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF8B0F2F),  // Reddish Maroon
                                        Color(0xFF5A0E5F),
                                      ]
                                  )
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () async{
                    
                                    //  var prefs =  await SharedPreferences.getInstance();
                                    // await prefs.setString(Keyname, Textedit.text.toString());
                                    //
                                    //  await prefs.setString(
                                    //      KeyEmail, emailController.text);
                                    //
                                    //
                                    //  await prefs.setString(
                                    //      Keypass, passController.text);
                                  onPressed: (dynamic namecontroller) async {
                    
                                    if (_keyform.currentState!.validate()) {
                    
                                      bool result = await localdp.getInstance.user_detail(
                                        username: namecontroller.text,
                                        usermail: emailcontroller.text,
                                        userpass: passcontroller.text,
                                      );
                    
                                      if (result) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Signup Successful")),
                                        );
                    
                                        Navigator.pop(context); // go to login
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Email already exists")),
                                        );
                                      }
                                    }
                                  };
                    
                                },
                                child: Text(
                                  'Sign In',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 23,
                                      color: Colors.white
                                  ),
                                ),
                              ),
                            ),
                          ),
                    
                                     SizedBox(height: 10,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   Text(
                                    'dont have Account',
                                    style: TextStyle(
                                        fontSize: 15, fontWeight: FontWeight.w300,color:  Color(0xFF8B0F2F), ),
                                                               ),
                                   SizedBox(width: 7,),
                                   InkWell(
                                     onTap: () {
                                       Navigator.push(context, MaterialPageRoute(builder: (context)=>signIn()));
                                     },
                                     child: Text(
                                       'SIGN IN',
                                       style: TextStyle(
                                         fontSize: 18, fontWeight: FontWeight.bold,color:  Color(0xFF8B0F2F), ),
                                     ),
                                   ),
                                 ],
                               ),
                    
                    
                    
                        ]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
        );
  }
}
