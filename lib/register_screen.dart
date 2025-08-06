import 'package:flutter/material.dart';
import 'package:flutter_application_04/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _ObscureIcon=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(left: 30)),
              Text(
                textAlign: TextAlign.left,
                "Register",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 53),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(left: 30)),
              Text(
                "Username",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
         
              Container(
                width: 500,
                height: 40,
                child: TextField(
                 style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Enter Yours User name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    )
                    
                  ),
                ),
              ),
          
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(left: 30)),
              Text(
                "Password",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
         
           Container(
            width: 500,
            height: 40,
            child: TextField(style: TextStyle(color: Colors.white),
              obscureText: _ObscureIcon,
              decoration: InputDecoration(
                hintText: "Enter Your Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ), 
                    // suffixIcon: Icon(Icons.visibility_off), 
                 suffixIcon: IconButton(
            icon: Icon(_ObscureIcon ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _ObscureIcon = !_ObscureIcon),),
                
              ),
            ),
          ),
        
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(left: 30)),
              Text(
                "Confirm Password",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 25),
        
           Container(
            width: 500,
            height: 40,
            child: TextField(style: TextStyle(color: Colors.white),
              obscureText: _ObscureIcon,
              decoration: InputDecoration(
                hintText: "Confirm  Your Password ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                 suffixIcon: IconButton(
            icon: Icon(_ObscureIcon ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _ObscureIcon = !_ObscureIcon),),
                
              ),
            ),
          ),
         

          SizedBox(height: 69),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(padding: EdgeInsets.only(left: 60)),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "Register",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff8875FF),
                  minimumSize: Size(510, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 140),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(children: [Text("Already have an account?")]),
              SizedBox(width: 5),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

