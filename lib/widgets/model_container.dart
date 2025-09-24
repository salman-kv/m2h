import 'package:flutter/material.dart';

class ModelContainer extends StatelessWidget {
  ModelContainer({
    super.key,
    required this.icon,
    required this.name,
    required this.top,
    required this.bottom,
  });
  final Icon icon;
  final String name;
  bool top;
  bool bottom;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(top ? 8 : 0),
          bottom: Radius.circular(bottom ? 8 : 0),
        ),
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(154, 0, 0, 0),
            const Color.fromARGB(68, 255, 235, 59),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            icon,
            const SizedBox(width: 20,),
            Text(name, style: TextStyle(color: Colors.white, fontSize: 18,fontWeight: FontWeight.w400)),
            Spacer(),
            Icon(Icons.chevron_right_outlined,color: Colors.white,)
          ],
        ),
      ),
    );
  }
}
