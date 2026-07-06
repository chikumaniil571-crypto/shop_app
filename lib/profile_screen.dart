import 'package:flutter/material.dart';
import 'package:shop_app/authenticaton/adress_screen.dart';

import 'authenticaton/widget/custom_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(fontWeight: FontWeight.bold),),

        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/image/men.webp'),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("shahid",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      Text("8848624286",style: TextStyle(color: Colors.grey),),

                    ],
                  )
                ],
              ),
            ),
            Text("Order History",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Card(
              child: CustomProfileItem(widgy: Icon(Icons.shopping_bag), title: 'My Orders', onTap: (){})
            ),
            Text("My Account",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Card(
              child: CustomProfileItem(widgy: Icon(Icons.person), title: 'Edit Profile', onTap: (){})
            ),

            Card(
              child: CustomProfileItem(widgy: Icon(Icons.location_on_outlined), title: 'My Addresses', onTap: () {
                Navigator.push(context,MaterialPageRoute(builder:(context)=>AddressesScreen()));
              },),
            ),
            Text("Help",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Card(
              child: CustomProfileItem(widgy: Icon(Icons.info_outline), title: "About", onTap: (){})
            )
          ],
        ),
      ),


    );
  }
}

