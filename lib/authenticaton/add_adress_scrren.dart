import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shop_app/authenticaton/address_model.dart';

class AddAdressScrren extends StatelessWidget {
   AddAdressScrren({super.key});

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final pinCodeController = TextEditingController();




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar:AppBar(
        title: const Text("Add Address"),
      ),
      body: Padding(padding:EdgeInsets.all(20),
      child: Column(
          spacing: 20,
        children: [
          TextField(
            controller: nameController,
            decoration:InputDecoration(
              prefixIcon: Icon(Icons.person),
              hintText: "Full Name",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              )
            ) ,
          ),
          SizedBox(height: 15),

          TextField(
            controller: phoneController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.phone),
              hintText: "Number",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              )
            ),
          ),
          SizedBox(height: 15),

          TextField(
            controller: cityController,
            decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_on_outlined),
                hintText: "City",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),
          SizedBox(height: 15),

          TextField(
            controller: pinCodeController,
            decoration: InputDecoration(
                prefixIcon: Icon(Icons.my_location),
                hintText: "Pincode",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),
          SizedBox(height: 15),

          TextField(
            controller: addressController,
            decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_on),
                hintText: "Address",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),

          InkWell(
            onTap: (){

                final box=Hive.box<AddressModel>('address');

                  box.add(
                  AddressModel(name: nameController.text,
                      number:phoneController.text,
                      pinCode:pinCodeController.text,
                      address:addressController.text,
                      city:cityController.text,
                  ));

              Navigator.pop(context);
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration:BoxDecoration(
              borderRadius: BorderRadius.circular(45),
              color: Colors.blueGrey,

              ),
             child: Text("Save Address",style: TextStyle(color: Colors.blue,fontSize:20,fontWeight: FontWeight.bold,),
              ),
            ),
          ),
        ],
      ),),
    );
  }
}
