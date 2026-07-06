import 'package:flutter/material.dart';

class WhatsappChatScreen extends StatelessWidget {
  const WhatsappChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor:Color(0xff13181e),
      appBar:AppBar(
        title: Text("whatsApp"),
        backgroundColor: Color(0xff13181e),
        foregroundColor: Colors.white,
        actions: [
          Icon(Icons.qr_code_scanner_rounded),
          SizedBox(width:15,),
          Icon(Icons.camera_alt_outlined),
          SizedBox(width:15,),
          Icon(Icons.more_vert),
          SizedBox(width:15,),
        ],
      ),
      body:Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 20,
          children: [
            TextField(decoration: InputDecoration(
                fillColor:Colors.grey,
                filled: true,
                hintText: "Search or Ask Met bijin",
                prefixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.search)),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                )
            ),),
            Row(
              spacing: 20,
              children: [
                CircleAvatar(
                  radius: 30,
                  child:Icon(Icons.person_2_outlined,size: 35,),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [

                    Text("shahid",style: TextStyle(color: Colors.white,fontSize: 19),),
                    Text("chiku seen ",style: TextStyle(color: Colors.white),)
                  ],

                ),
                Spacer(),
                Column(
                  children: [
                    Text("10.00",style:TextStyle(color: Colors.green,fontSize:15 ),),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 10,
                      child:Text("1",style: TextStyle(color: Colors.black,fontSize: 15),) ,
                    ),

                  ],
                )
              ],

            ),
            Row(
              spacing: 20,
              children: [
                CircleAvatar(
                  radius: 30,
                  child:Icon(Icons.person_2_outlined,size: 35,),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [

                    Text("Bijin",style: TextStyle(color: Colors.white,fontSize: 19),),
                    Text("Enthalla ",style: TextStyle(color: Colors.white),)
                  ],

                ),
                Spacer(),
                Column(
                  children: [
                    Text(" 5.30",style:TextStyle(color: Colors.green,fontSize:15 ),),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 10,
                      child:Text("2",style: TextStyle(color: Colors.black,fontSize: 15),) ,
                    ),

                  ],
                )
              ],

            ),
            Row(
              spacing: 20,
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person_2_outlined,size: 35,),

                ),
                Column(
                  crossAxisAlignment:CrossAxisAlignment.start ,
                  spacing: 10,
                  children: [
                    Text("Alen",style: TextStyle(color: Colors.white,fontSize: 19),),
                    Text("Examinte note undo",style: TextStyle(color: Colors.white),)

                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    Text(" 7.00",style:TextStyle(color: Colors.green,fontSize:15 ),),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 10,
                      child:Text("2",style: TextStyle(color: Colors.black,fontSize: 15),) ,
                    ),
                  ],
                )
              ],
            ),
            Row(
              spacing: 20,
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person_2_outlined,size: 35,),

                ),
                Column(
                  crossAxisAlignment:CrossAxisAlignment.start ,
                  spacing: 10,
                  children: [
                    Text("Neharshan",style: TextStyle(color: Colors.white,fontSize: 19),),
                    Text("nale varunundo",style: TextStyle(color: Colors.white),)

                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    Text(" 9.00",style:TextStyle(color: Colors.green,fontSize:15 ),),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 10,
                      child:Text("1",style: TextStyle(color: Colors.black,fontSize: 15),) ,
                    ),
                  ],
                )
              ],
            ),


          ],
        ),
      ),
    );

  }
}
