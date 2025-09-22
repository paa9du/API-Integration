import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../ApiServices/apiEndpoint.dart';

class SignUpPage extends StatefulWidget {
  SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _reEnterPasswordController =
      TextEditingController();

  final SignUpController studentInfoController = Get.put(SignUpController());
  final endpointApiClient apiClient = Get.find<endpointApiClient>();
  // final LoadingController controller = Get.put(LoadingController());
  final RxBool _isPasswordVisible = false.obs;
  final RxBool _isRePasswordVisible = false.obs;

  // Move the regex pattern definitions to be static or final constants
  String sanitizeInput(String input) {
    // Remove single, double, and triple quotation marks
    return input.replaceAll(RegExp(r"[\'\“”]"), '').trim();
  }

  void _verifyCredentials() {
    // Validate if any fields are empty
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _userNameController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _reEnterPasswordController.text.isEmpty) {
      // showCustomSnackbar(
      //   title: 'Invalid Credentials',
      //   message: 'Please fill all the details',
      //   backgroundColor: Colors.red,
      //   textColor: Colors.white,
      // );
      return;
    }

    // Check if the email is valid
    final emailRegEx = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegEx.hasMatch(_emailController.text)) {
      // showCustomSnackbar(
      //   title: 'Invalid Email',
      //   message: 'Please enter a valid email address',
      //   backgroundColor: Colors.red,
      //   textColor: Colors.white,
      // );
      return;
    }

    // Check if the passwords match
    if (_passwordController.text != _reEnterPasswordController.text) {
      // showCustomSnackbar(
      //   title: 'Password Mismatch',
      //   message: 'The passwords do not match',
      //   backgroundColor: Colors.red,
      //   textColor: Colors.white,
      // );
      return;
    }

    // Save sanitized data
    studentInfoController.saveStudentInfo(
      sanitizeInput(_firstNameController.text),
      sanitizeInput(_lastNameController.text),
      sanitizeInput(_emailController.text),
      sanitizeInput(_userNameController.text),
      sanitizeInput(_passwordController.text),
      sanitizeInput(_reEnterPasswordController.text),
    );

    // Print saved data in the console
    print(studentInfoController.getStudentInfo());

    // Retrieve the saved student info
    final studentInfo = studentInfoController.getStudentInfo();
    // Call the API if all validations pass
    studentRegistration();
  }

  Future<void> studentRegistration() async {
    try {
      // controller.isLoading.value = true;

      // Calling the actual registration API with validated data
      final response = await apiClient.studentRegistration(
        _userNameController.text,
        _emailController.text,
        _passwordController.text,
        _firstNameController.text,
        _lastNameController.text,
      );

      // Set the response to the controller (or handle it as needed)
      // controller.studentRegistartion.value = response;
    } catch (error) {
      print("Error occurred during registration: $error");
    } finally {
      // controller.isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100.0,
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 0, top: 46),
              child: Text(
                'SignUp Information',
                // style: FontStyleUtilities.f20(
                //   fontColor: ColorUtilities.colorBlack,
                //   fontWeight: FWT.semiBold,
                // ),
              ),
            ),
          ],
        ),
        leading: Padding(
          padding: const EdgeInsets.only(right: 0),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(9999.0),
                topRight: Radius.circular(19.0),
              ),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Get.back();
              },
              iconSize: 30.0,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 26, right: 26, top: 0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // First Name Field
                          Text(
                            'First Name *',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          TextFormField(
                            controller: _firstNameController,
                            decoration: _buildInputDecoration(
                              'Enter Your First Name',
                            ),
                            cursorColor: Colors.green,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 15),

                          // Last Name Field
                          Text(
                            'Last Name *',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          TextFormField(
                            controller: _lastNameController,
                            decoration: _buildInputDecoration(
                              'Enter Your Last Name',
                            ),
                            cursorColor: Colors.green,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 15),

                          // Email Field
                          Text(
                            'Email *',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          TextFormField(
                            controller: _emailController,
                            decoration: _buildInputDecoration(
                              'Enter Your email',
                            ),
                            keyboardType: TextInputType.emailAddress,
                            cursorColor: Colors.green,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 15),

                          // User Name Field
                          Text(
                            'User Name *',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          TextFormField(
                            controller: _userNameController,
                            decoration: _buildInputDecoration(
                              'Enter Your UserName',
                            ),
                            keyboardType: TextInputType.text,
                            cursorColor: Colors.green,
                            maxLines: 1,
                          ),
                          const SizedBox(height: 15),

                          // Password Field
                          Text(
                            'Password *',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          // TextFormField(
                          //   controller: _passwordController,
                          //   decoration:
                          //       _buildInputDecoration('Enter Your Password'),
                          //   cursorColor: Colors.green,
                          //   obscureText: true,
                          //   maxLines: 1,
                          // ),
                          Obx(
                            () => TextFormField(
                              controller: _passwordController,
                              obscureText: !_isPasswordVisible
                                  .value, // Toggle visibility
                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isPasswordVisible.value
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    _isPasswordVisible.value =
                                        !_isPasswordVisible.value; // Toggle
                                  },
                                ),
                                fillColor: Colors.white,
                                filled: true,
                                hintText: 'Enter Your Password',
                                hintStyle: const TextStyle(color: Colors.grey),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.green,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 0.0,
                                  horizontal: 12.0,
                                ),
                              ),

                              cursorColor: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 15),

                          // Re-enter Password Field
                          Text(
                            'Re-Enter Password*',
                            // style: FontStyleUtilities.f15(
                            //   fontColor: ColorUtilities.colorBlack,
                            //   fontWeight: FWT.medium,
                            // ),
                          ),
                          const SizedBox(height: 5),
                          Obx(
                            () => TextFormField(
                              controller: _reEnterPasswordController,
                              obscureText: !_isRePasswordVisible.value,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isRePasswordVisible.value
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    _isRePasswordVisible.value =
                                        !_isRePasswordVisible.value;
                                  },
                                ),
                                hintText: 'Re-Enter Your Password',
                                hintStyle: const TextStyle(color: Colors.grey),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: const BorderSide(
                                    color: Colors.green,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 0.0,
                                  horizontal: 12.0,
                                ),
                              ),
                              cursorColor: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 10,
                ),
                child: Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: _verifyCredentials,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: Text(
                      'Sign Up',
                      // style: FontStyleUtilities.f16(
                      //   fontColor: ColorUtilities.colorWhite,
                      //   fontWeight: FWT.bold,
                      // ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Obx(
          //   () => controller.isLoading.value
          //       ? LoadingOverlay(isLoading: controller.isLoading)
          //       : const SizedBox.shrink(),
          // ),
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hintText) {
    return InputDecoration(
      fillColor: Colors.white,
      filled: true,
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Colors.green),
      ),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 0.0,
        horizontal: 12.0,
      ),
    );
  }
}

class SignUpController extends GetxController {
  var studentInfo = <String, String>{}.obs;

  void saveStudentInfo(
    String firstName,
    String lastName,
    String email,
    String userName,
    String password,
    String reEnterPassword,
  ) {
    studentInfo.value = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'userName': userName,
      'password': password,
      'reEnterPassword': reEnterPassword,
    };
  }

  // Get saved student info as a Map
  Map<String, String> getStudentInfo() {
    return studentInfo.value; // Return the actual map, not JSON
  }

  // Get saved student info as a JSON string
  String getStudentInfoAsJson() {
    return jsonEncode(studentInfo.value); // Convert map to JSON string
  }
}
