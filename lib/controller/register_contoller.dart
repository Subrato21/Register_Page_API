import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:registration_api/services/registration_services.dart';

class RegisterContoller extends GetxController {
  final usernameController = TextEditingController().obs;
  final firstnameController = TextEditingController().obs;
  final lastnameController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final RegistrationServices _registrationServices = RegistrationServices();

  void registerApi() async {
    isLoading(true);
    errorMessage('');

    try {
      final success = await _registrationServices.registration(
        usernameController.value.text,
        firstnameController.value.text,
        lastnameController.value.text,
        passwordController.value.text,
      );
      if (success) {
        Get.snackbar(
          'Successfully Registered a New User',
          'Happy to get you as a user!',
        );
      } else {
        Get.snackbar("Registrations Failed!", 'Something wrong happened!');
      }
    } catch (e) {
      errorMessage(e.toString());
      Get.snackbar('Exception', errorMessage.value);
    } finally {
      isLoading(false);
    }
  }
}
