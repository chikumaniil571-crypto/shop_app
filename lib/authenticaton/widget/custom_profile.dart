import 'package:flutter/material.dart';

class CustomProfileItem extends StatelessWidget {
  final Widget widgy;
  final String title;
  final VoidCallback onTap;

  const CustomProfileItem({
    super.key,
    required this.widgy,
    required this.title,
    required this.onTap,

  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(Icons.location_on_outlined),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios,size: 20),
    );
  }
}
