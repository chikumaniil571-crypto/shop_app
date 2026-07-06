import 'package:flutter/material.dart';

import 'login_page.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

    class _SignUpState extends State<SignUp> {
    bool isVisible = true;
    bool isVisible1 = true;

    @override

    Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(),
      body: Padding(padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            TextFormField(
              decoration: InputDecoration(
                  hintText:"Enter your name",
                  prefixIcon: Icon(Icons.person_add_alt_sharp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                  hintText:"Enter your email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),

                  )
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                  hintText: "Enter your phone number",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )

              ),
            ),
            TextFormField(
              obscureText: isVisible,
              decoration: InputDecoration(
                  hintText: "Enter password",
                  prefixIcon: Icon(Icons.security),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isVisible = !isVisible;
                    });
                  }, icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
              ),
            ),TextFormField(
              obscureText: isVisible1,
              decoration: InputDecoration(
                  hintText: "Confirm password",
                  prefixIcon: Icon(Icons.security),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isVisible1 = !isVisible1;
                    });
                  }, icon: Icon(isVisible1 ? Icons.visibility : Icons.visibility_off)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  )
              ),
            ),
            SizedBox(
              height: 50,
              width: double.infinity,

              child:ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
                onPressed: (){}, child: Text("sign up",style:TextStyle(color:Colors.blue,fontSize: 15) ,),
              ),
            ),
            Row(
              children: <Widget>[
                Text("Already have a account?",style: TextStyle(color:Colors.black,fontSize: 10),),
                TextButton(
                  onPressed: (){},
                  child: Text(
                    'login',style: TextStyle(
                      color: Colors.blue,fontSize: 10
                  ),
                  ),
                ),
                TextButton(
                    onPressed: (){
                      // Navigator.push(context,MaterialPageRoute(builder:(context)=>LoginPage()));
                    },
                    child: Text("hello")
                ),

              ],
            )
          ],

        ),
      ),

    );
  }
}



