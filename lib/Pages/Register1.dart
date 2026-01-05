import 'package:flutter/material.dart';
import 'package:projeckt_form/Pages/Register2.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();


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

      await miya.setString("name", _nameController.text);
      await miya.setString("surname", _surnameController.text);

      await Future.delayed(Duration(seconds: 2));

      // Homega o'tkazyapmiz
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => Register2()
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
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
                      Text("First Register",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900
                      ),
                      ),
                      SizedBox(height: 25,),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: "Name",
                          labelStyle: TextStyle(
                              color: Colors.blueAccent
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Name yozing!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: _surnameController,
                        decoration: InputDecoration(
                          labelText: "Surname",
                          labelStyle: TextStyle(
                              color: Colors.blueAccent
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blueAccent, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Surname yozing!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 25,),
                      ElevatedButton(
                          onPressed: save,
                          child: Text(
                            "Create",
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