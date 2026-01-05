import 'package:flutter/material.dart';
import 'package:projeckt_form/Pages/Profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Register3 extends StatefulWidget {
  const Register3({super.key});

  @override
  State<Register3> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<Register3> {
  final _formKey = GlobalKey<FormState>();


  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();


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

      await miya.setString("phone", _phoneController.text);
      await miya.setString("location", _locationController.text);

      await Future.delayed(Duration(seconds: 2));

      // Homega o'tkazyapmiz
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => ProfilePage()
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade900,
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
                      Text("Third Register",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade900
                      ),
                      ),
                      SizedBox(height: 25,),
                      TextFormField(
                        controller: _locationController,
                        decoration: InputDecoration(
                          labelText: "Location",
                          labelStyle: TextStyle(
                              color: Colors.greenAccent
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Location To'liq emas";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: _phoneController,
                        decoration: InputDecoration(
                          labelText: "Phone",
                          labelStyle: TextStyle(
                              color: Colors.greenAccent
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.greenAccent, width: 3)
                          ),
                        ),
                        validator: (value){
                          if(!value!.startsWith("+998")){
                            return "Telefon raqami +998 bilan boshlansin";
                          }
                          else if(value!.length != 13){
                            return "Telefon raqami noto'g'ri";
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