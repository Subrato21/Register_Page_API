import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:registration_api/controller/register_contoller.dart';

class HomePage extends StatelessWidget {
  final RegisterContoller registerController = Get.put(RegisterContoller());
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registration Page with GetX'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: registerController.usernameController.value,
              decoration: InputDecoration(hintText: 'Email'),
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: registerController.firstnameController.value,
                    decoration: InputDecoration(hintText: 'First Name'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: registerController.lastnameController.value,
                    decoration: InputDecoration(hintText: 'Last Name'),
                  ),
                ),
              ],
            ),
            TextFormField(
              controller: registerController.passwordController.value,
              decoration: InputDecoration(hintText: 'Password'),
            ),
            SizedBox(height: 50),
            Obx(() {
              return InkWell(
                onTap: registerController.isLoading.value
                    ? null
                    : registerController.registerApi,
                child: registerController.isLoading.value
                    ? const CircularProgressIndicator()
                    : Container(
                        height: 45,
                        color: Colors.grey[700],
                        child: Center(child: Text('Register')),
                      ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
