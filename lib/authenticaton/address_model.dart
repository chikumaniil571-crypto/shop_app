import 'package:hive/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0)
class AddressModel {

  @HiveField(0)
  final String name;
  @HiveField(1)
  final String number;
  @HiveField(2)
  final String pinCode;
  @HiveField(3)
  final String address;
  @HiveField(4)
  final String city;

  AddressModel({
    required this.name,
    required this.number,
    required this.pinCode,
    required this.address,
    required this.city,
});

}

List<AddressModel>address=[];