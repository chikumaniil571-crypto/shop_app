import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shop_app/authenticaton/address_model.dart';

class EditAddress extends StatefulWidget {
  final AddressModel address;
  final int index;

  const EditAddress({super.key, required this.address, required this.index});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController cityController;
  late TextEditingController pinCodeController;
  late TextEditingController addressController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.address.name);
    phoneController = TextEditingController(text: widget.address.number);
    cityController = TextEditingController(text: widget.address.city);
    pinCodeController = TextEditingController(text: widget.address.pinCode);
    addressController = TextEditingController(text: widget.address.address);
  }

  void updateAddress() {
    final box = Hive.box<AddressModel>('address');
    box.putAt(
      widget.index,
      AddressModel(
        name: nameController.text,
        number: phoneController.text,
        pinCode: pinCodeController.text,
        address: addressController.text,
        city: cityController.text,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Address")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          spacing: 20,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                hintText: "Full Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 15),

            TextField(
              controller: phoneController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.phone),
                hintText: "Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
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
                ),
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
                ),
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
                ),
              ),
            ),

            InkWell(
              onTap: updateAddress,
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(45),
                  color: Colors.blueGrey,
                ),
                child: Text(
                  "Save Address",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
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
