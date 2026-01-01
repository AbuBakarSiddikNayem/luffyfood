import 'package:flutter/material.dart';
import 'package:luffyfood/Src/Components/my_button.dart';
import 'package:luffyfood/Src/Components/my_textfield.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  //Text editing controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Icon(
              Icons.upload,
              size: 100,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),

            SizedBox(height: 25),

            //message
            Text(
              "Admin Panel",
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),

            SizedBox(height: 25),

            //email textfield
            MyTextfield(
              controller: nameController,
              hintText: 'Food Name',
              obscureText: false,
            ),

            SizedBox(height: 10),

            //password textfield
            MyTextfield(
              controller: descriptionController,
              hintText: 'Price',
              obscureText: true,
            ),

            SizedBox(height: 10),

            //login button
            MyButton(onTap: () {}, text: "Upload"),

            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
