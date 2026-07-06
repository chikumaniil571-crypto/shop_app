import 'package:flutter/material.dart';

import 'package:hive_flutter/adapters.dart';
import 'package:shop_app/authenticaton/add_adress_scrren.dart';
import 'package:shop_app/edit_address.dart';

import 'address_model.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _State();
}

class _State extends State<AddressesScreen> {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box<AddressModel>('address');
    return Scaffold(
      backgroundColor: Colors.white10,
      appBar: AppBar(),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<AddressModel> box, _) {
          if (box.isEmpty) {
            return Center(child: Text("No data available"));
          }
          return ListView.builder(
            itemCount: box.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final address = box.getAt(index)!;
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 15,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(address.name),
                          Spacer(),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditAddress(
                                    address: address,
                                    index: index,
                                  ),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                        ],
                      ),
                      Text(address.number),
                      Text(address.pinCode),
                      Text(address.city),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddAdressScrren()),
          );
          setState(() {});
        },
        label: Text("Add Address"),
      ),
    );
  }
}
