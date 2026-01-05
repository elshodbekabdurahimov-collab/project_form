import 'package:flutter/material.dart';
import 'package:projeckt_form/Pages/Register3.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Register2 extends StatefulWidget {
  const Register2({super.key});

  @override
  State<Register2> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<Register2> {
  final _formKey = GlobalKey<FormState>();


  final _emailController = TextEditingController();
  final _passController = TextEditingController();


  Future<void> save() async {
    if(_formKey.currentState!.validate()){

      // Xabar chiqaryapmiz
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Account Created ✅"
          ),
          duration: Duration(seconds: 2),
        ),
      );

      // Ma'lumot saqlayapmiz
      final miya = await SharedPreferences.getInstance();

      await miya.setString("email", _emailController.text);
      await miya.setString("pass", _passController.text);

      await Future.delayed(Duration(seconds: 2));

      // Homega o'tkazyapmiz
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => Register3()
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade900,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
            key: _formKey,
            child: Center(
              child: Card(
                elevation: 15,
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Second Register",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.red.shade900
                      ),
                      ),
                      SizedBox(height: 25,),
                      TextFormField(
                        controller: _passController,
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: TextStyle(
                              color: Colors.red
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(value!.length != 4){
                            return "Parol 4ta belgidan iborat bo'lsin";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: "Email",
                          labelStyle: TextStyle(
                              color: Colors.red
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.red, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(!value!.contains("@")){
                            return "Email noto'g'ri!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 25,),
                      ElevatedButton(
                          onPressed: save,
                          child: Text(
                            "Complete",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17
                            ),
                          )
                      )
                    ],
                  ),
                ),
              ),
            )
        ),
      ),
    );
  }
}